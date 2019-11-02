From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Sat, 02 Nov 2019 20:23:48 +0000
Message-ID: <72597.c549077907@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-549077907
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting the error on GNOME even with  `programs.gnupg.agent.enable = true`:

```ShellSession
$ nixos-option -I nixos-config=/etc/nixos/configuration.nix programs.gnupg.agent.enable
Value:
true
$ nixos-option -I nixos-config=/etc/nixos/configuration.nix programs.gnupg.agent.pinentryFlavor
Value:
"gnome3"
$ gpg --clearsign README.md
gpg: signing failed: No pinentry
gpg: README.md: clear-sign failed: No pinentry
```

I rebooted my computer after rebuilding the system but the systemd service is not started. Instead the `gpg` command starts `gpg-agent --homedir /home/jtojnar/.config/gnupg --use-standard-socket --daemon`. Even when I manually run  `systemctl --user start gpg-agent.service`, the program will still spawn the command without `--pinentry-program` flag:

```ShellSession
$ ps aux | grep gpg-agent
jtojnar   2558  0.0  0.0 277340  3000 ?        SLs  21:13   0:00 /nix/store/crscs7zndgn64kin4s4mknsf6ya46mp2-gnupg-2.2.17/bin/gpg-agent --supervised --pinentry-program /nix/store/dalpfpjgzhg689c8hyfq8a57w56hma8w-pinentry-1.1.0-gnome3/bin/pinentry
```

I also had to apply the following patch for correct pinentry to be passed as an argument:

```patch
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5589,7 +5589,7 @@ in
   pinentry-emacs = (stdenv.lib.getOutput "emacs" pinentry);
   pinentry-gtk2 = (stdenv.lib.getOutput "gtk2" pinentry);
   pinentry-qt = (stdenv.lib.getOutput "qt" pinentry);
-  pinentry-gnome = (stdenv.lib.getOutput "gnome" pinentry);
+  pinentry-gnome = (stdenv.lib.getOutput "gnome3" pinentry);
 
   pinentry_mac = callPackage ../tools/security/pinentry/mac.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa;
```

cc @flokli
