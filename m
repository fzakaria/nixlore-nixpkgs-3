From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM: No such interface 'org.freedesktop.DisplayManager.AccountsService'
Date: Wed, 15 Aug 2018 18:14:30 +0000
Message-ID: <45059.c413286680@nixpkgs.nixlore.dev>
In-Reply-To: <45059@nixpkgs.nixlore.dev>
References: <45059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45059#issuecomment-413286680
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea – I thought the interface files were only for introspection or something. I tried linking to `/run/current-system` by adding it to `environment.systemPackages` but that does not seem to help. You can try the `/etc` route but I do not see it documented anywhere. Though, I do not see the one in data dirs documented either – perhaps it is really just for applications like d-feet. But the data should be available through dbus interface so I do not see the need for installing the XML files.

On a side note, [accountsservice looks](https://gitlab.freedesktop.org/accountsservice/accountsservice/blob/8a96984ff799ba1200d7f2c9f8139be0f33bf29c/src/extensions.c#L93-114) for the interface symlinks in `$XDG_DATA_DIRS/accountsservice`, so something like the following might be good:

```patch
--- a/nixos/modules/services/desktops/accountsservice.nix
+++ b/nixos/modules/services/desktops/accountsservice.nix
@@ -43,6 +43,9 @@
     } // (mkIf (!config.users.mutableUsers) {
       environment.NIXOS_USERS_PURE = "true";
     });
+
+    # Extensions
+    environment.pathsToLink = [ "/share/accountsservice" ];
   };
 
 }
```
