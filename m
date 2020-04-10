From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[20.03]_gpgconf_=E2=80=93_gpg-agent.conf_not_respected?=
Date: Fri, 10 Apr 2020 21:10:15 +0000
Message-ID: <81784.c612219174@nixpkgs.nixlore.dev>
In-Reply-To: <81784@nixpkgs.nixlore.dev>
References: <81784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81784#issuecomment-612219174
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthew-piziak I made gpg-agent a bit more spammy:
```
diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index 7a3cb588ee7..65a92aef5ee 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -96,7 +96,7 @@ in
     # This overrides the systemd user unit shipped with the gnupg package
     systemd.user.services.gpg-agent = mkIf (cfg.agent.pinentryFlavor != null) {
       serviceConfig.ExecStart = [ "" ''
-        ${cfg.package}/bin/gpg-agent --supervised \
+        ${cfg.package}/bin/gpg-agent -vv --debug --supervised \
           --pinentry-program ${pkgs.pinentry.${cfg.agent.pinentryFlavor}}/bin/pinentry
       '' ];
     };
```

After switching my system to that config, I did a 
```
systemctl --user daemon-reload
systemctl --user restart gpg-agent
```

And watching the log (`journalctl --user -u gpg-agent -n -f`) shows `gpg-agent` is reading from `gpg-agent.conf`:
```
Apr 10 23:04:45 tp.flokli.de systemd[2252]: Started GnuPG cryptographic agent and passphrase cache.
Apr 10 23:04:45 tp.flokli.de gpg-agent[27465]: gpg-agent[27465]: reading options from '/home/flokli/.gnupg/gpg-agent.conf'
```

It also log if the file couldn't be found:
```
Apr 10 23:03:39 tp.flokli.de systemd[2252]: Started GnuPG cryptographic agent and passphrase cache.
Apr 10 23:03:39 tp.flokli.de gpg-agent[27209]: gpg-agent[27209]: Note: no default option file '/home/flokli/.gnupg/gpg-agent.conf'
```

That was with latest master - I'll check with 20.03 in a minute.
