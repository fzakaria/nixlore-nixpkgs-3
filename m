From: "wwilson" <wwilson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Mon, 15 Nov 2021 21:32:57 +0000
Message-ID: <75888.c969341856@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-969341856
X-GitHub-Login: wwilson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We ran into this issue at Antithesis, and I think have some insight into the core problem.

First of all, it doesn't only affect dockerTools.buildLayeredImage. In principle, any Nix build that uses GNU Tar can have this happen. The core problem is that tar considers an updated ctime to be a "modification" to an input file, however all kinds of totally nondeterministic and unpredictable things can cause a change to the ctime: for instance another process adding or removing a hard link to the file in question. This is why auto-optimise-store can trigger the issue, but the thing is all kinds of other stuff running on your system could do it! It's Tar's behavior here that is unreasonable.

Tar itself seems to be somewhat aware that this is an overly conservative check. It uses exit code 1 to signal "warnings", and then proceeds to go ahead with the archive operation. Throughout the tar code base, it's 2 that is used to signal actual fatal errors. On the other hand, we don't want to patch Dockertools etc. to ignore tar exit code 1, since there could be other tar "warnings" that are sound and that should trigger Nix builds to fail.

For now we've done the following as an absolutely minimal patch to tar, only changing the exit code in this ctime modification case:

```diff
diff -u --recursive tar-1.34/src/create.c tar-1.34-patched/src/create.c
--- tar-1.34/src/create.c	2021-02-04 09:00:33.000000000 -0500
+++ tar-1.34-patched/src/create.c	2021-10-28 13:43:10.651890357 -0400
@@ -1836,7 +1836,8 @@
 	      WARNOPT (WARN_FILE_CHANGED,
 		       (0, 0, _("%s: file changed as we read it"),
 			quotearg_colon (p)));
-	      set_exit_status (TAREXIT_DIFFERS);
+	      //Antithesis: ctime changes for harmless reasons like hardlink creation, breaking nix builds nondeterministically
+	      //set_exit_status (TAREXIT_DIFFERS);
 	    }
 	  else if (atime_preserve_option == replace_atime_preserve
 		   && fd && (is_dir || original_size != 0)
```

The trouble is that pretty much everything in nixpkgs depends on tar, so we don't want to override pkgs.gnutar in an overlay, because doing so would mean we lose all benefit from Hydra. It's really up to the Nix community to decide how it wants to approach this. However my quick search of github suggests that this is actually the underlying cause of many different open issues related to build flakiness, some involving dockertools, some not.
