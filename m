From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Tue, 09 Apr 2019 20:42:17 +0000
Message-ID: <49783.c481427527@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-481427527
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I really don't feel good having stuff in `configuration.nix` that's actually a disguised command line… :/

Me neither, but currently we don't have much choice…

 
> Something that would sound nicer to me would be an `setup-nextcloud` executable that the user would have to manually run, and a bare-bones `nextcloud` module that does not handle setup or configuration and just makes sure that the systemd unit is setup.
> At least the error is obvious (enabling the module without having run the executable would fail), all module options actually mean something, and the impure operation is made explicit. 


I really like the fact that we can set up the Nextcloud instance in an unattended fashion, without having to worry about manual setting things up.
I really don't want to end with more imperative setup steps than necessary.

> Either that or, similar to `services.postgresql.initialScript`, rename all the options so it's explicit that they're used only for initial configuration.

In theory, we could move some of the options in `services.nextcloud.config.*` to `services.nextcloud.initialConfig.*` to make it more obvious what isn't applied continuously. But TBH, I'd rather like to see the state/config mixing fixed upstream than having to introduce more mental complexity here, especially if this gets fixed and we end up with both incarnations.

Really, this issue only occurs while a user changes nextcloud database parameters (mostly while tweaking his initial setup), and not having read the module documentation, where the behaviour is documented.

What about adding the following (subtile) log statement, to point users to the docs when they peek into the logs while things are not working as expected?

```
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 7b3af60ae24..a4665a37f36 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -347,6 +347,8 @@ in {
             # Do not install if already installed
             if [[ ! -e ${cfg.home}/config/config.php ]]; then
               ${occInstallCmd}
+            else
+              echo "${cfg.home}/config/config.php already exists, skipping installation / db reconfiguration (see docs)…"
             fi
 
             ${occ}/bin/nextcloud-occ upgrade
```
