From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.ddclient not linking /etc/ddclient.conf
Date: Wed, 02 Nov 2016 22:51:03 +0000
Message-ID: <20101.c258023551@nixpkgs.nixlore.dev>
In-Reply-To: <20101@nixpkgs.nixlore.dev>
References: <20101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20101#issuecomment-258023551
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the `/etc/static/ddclient.conf` file created?

Perhaps related to 5bca9297ffb7806b3b350938ab652befb2cd1c24? Maybe the `enable` in the `environment.etc` is not actually set to true? Would you mind trying to build your environment with this patch applied?

``` patch
diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
index 5050ecb..7a46cd3 100644
--- a/nixos/modules/services/networking/ddclient.nix
+++ b/nixos/modules/services/networking/ddclient.nix
@@ -119,7 +119,7 @@ in
       home = stateDir;
     };

-    environment.etc."ddclient.conf" = {
+    environment.etc."ddclient.conf" = builtins.trace config.services.ddclient.configFile {
       enable = config.services.ddclient.configFile == /etc/ddclient.conf;
       uid = config.ids.uids.ddclient;
       mode = "0600";
```

It should print `trace: /etc/ddclient.conf`.
