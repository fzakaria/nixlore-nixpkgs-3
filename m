From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spamassassin: sa-learn command does not work
Date: Tue, 26 Sep 2017 11:24:43 +0000
Message-ID: <29414.c332168309@nixpkgs.nixlore.dev>
In-Reply-To: <29414@nixpkgs.nixlore.dev>
References: <29414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29414#issuecomment-332168309
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti can you try this patch?

```
diff --git a/nixos/modules/services/mail/spamassassin.nix b/nixos/modules/services/mail/spamassassin.nix
index fc8396cd85..580cba67e8 100644
--- a/nixos/modules/services/mail/spamassassin.nix
+++ b/nixos/modules/services/mail/spamassassin.nix
@@ -64,6 +64,14 @@ in
         default = "";
       };

+      createImpureEnvironmentSymlink = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Set createImpureEnvironmentSymlink to `true` if you need to run sa-learn manually from a shell as it will then create a symlink in /etc/spamassassin to the `spamd-env`. `sa-learn` needs a way to find the configuration of spamassassin in order to process the emails or you will get this error message: "config: could not find site rules directory".
+        '';
+      };
+
       initPreConf = mkOption {
         type = types.str;
         description = "The SpamAssassin init.pre config.";
@@ -182,6 +190,11 @@ in
           echo "This spamassassin does not support global '/etc/spamassassin' folder for configuration as this would be impure. Merge your configs into 'services.spamassassin' and remove the '/etc/spamassassin' folder to make this service work. Also see 'https://github.com/NixOS/nixpkgs/pull/26470'.";
           exit 1
         fi
+
+        ${optionalString cfg.createImpureEnvironmentSymlink ''
+          ln -sf ${spamdEnv} /etc/spamassassin
+        ''}
+
         echo "Recreating '/var/lib/spamasassin' with creating '3.004001' (or similar) and 'sa-update-keys'"
         mkdir -p /var/lib/spamassassin
         chown spamd:spamd /var/lib/spamassassin -R

```

If that works for you, i'll make a PR with it ;-)
