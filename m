From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: journald not saving logs to disk
Date: Wed, 02 Sep 2015 20:04:29 +0000
Message-ID: <9614.c137228419@nixpkgs.nixlore.dev>
In-Reply-To: <9614@nixpkgs.nixlore.dev>
References: <9614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9614#issuecomment-137228419
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can see this as well. It's probably 5d02c02a9bfd6912e4e0f700b1b35e76d1d6bd3f, ~~sounds like this might be needed as well~~ (EDIT: bleh, this doesn't create the journal directory either):

```
diff --git nixos/modules/system/boot/systemd.nix nixos/modules/system/boot/systemd.nix
index 05369da..f290253 100644
--- nixos/modules/system/boot/systemd.nix
+++ nixos/modules/system/boot/systemd.nix
@@ -733,6 +733,7 @@ in
       };

     environment.etc."tmpfiles.d/systemd.conf".source = "${systemd}/example/tmpfiles.d/systemd.conf";
+    environment.etc."tmpfiles.d/var.conf".source = "${systemd}/example/tmpfiles.d/var.conf";
     environment.etc."tmpfiles.d/x11.conf".source = "${systemd}/example/tmpfiles.d/x11.conf";

     environment.etc."tmpfiles.d/nixos.conf".text =
```

Details: in `systemd.conf`, we have

```
z /var/log/journal 2755 root systemd-journal - -
z /var/log/journal/%m 2755 root systemd-journal - -
```

but looks like that's not actually enough (`man tmpfiles.d`):

```
       z
           Adjust the access mode, group and user, and restore the SELinux security context of a file or directory, if it exists. Lines of this type accept shell-style globs in place of normal path names. Does not follow symlinks.
```
