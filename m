From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findutils: disable a bogus test
Date: Sat, 15 Sep 2018 07:39:24 +0000
Message-ID: <46669.rc217878678@nixpkgs.nixlore.dev>
In-Reply-To: <46669.patch.ef04b4f28331@nixpkgs.nixlore.dev>
References: <46669@nixpkgs.nixlore.dev> <46669.patch.ef04b4f28331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46669#discussion_r217878678
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/findutils/disable-getdtablesize-test.patch b/pkgs/tools/misc/findutils/disable-getdtablesize-test.patch
> @@ -0,0 +1,25 @@
> +diff --git a/tests/test-dup2.c b/tests/test-dup2.c
> +--- a/tests/test-dup2.c
> ++++ b/tests/test-dup2.c
> +@@ -157,8 +157,6 @@ main (void)
> +       ASSERT (close (255) == 0);
> +       ASSERT (close (256) == 0);
> +     }
> +-  ASSERT (dup2 (fd, bad_fd - 1) == bad_fd - 1);

Is the value of bad_fd also `getdtablesize()`?
