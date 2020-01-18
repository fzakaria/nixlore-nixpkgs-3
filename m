From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sslh: make it possible (and the default) to listen on ipv6, plus regression test
Date: Sat, 18 Jan 2020 13:59:21 +0000
Message-ID: <77982.rc368228347@nixpkgs.nixlore.dev>
In-Reply-To: <77982.rc368228044@nixpkgs.nixlore.dev>
References: <77982@nixpkgs.nixlore.dev> <77982.rc368228044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77982#discussion_r368228347
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
> @@ -56,9 +60,9 @@ in
>        };
>  
>        listenAddress = mkOption {
> -        type = types.str;
> -        default = "0.0.0.0";
> -        description = "Listening address or hostname.";
> +        type = types.coercedTo types.str singleton (types.listOf types.str);
> +        default = [ "0.0.0.0" "[::]" ];

I tried with the test and it does not work.
```diff
diff --git a/nixos/tests/sslh.nix b/nixos/tests/sslh.nix
index 8f8b4a83578..7cc3ece152a 100644
--- a/nixos/tests/sslh.nix
+++ b/nixos/tests/sslh.nix
@@ -18,6 +18,7 @@ import ./make-test-python.nix {
       services.sslh = {
         enable = true;
         transparent = true;
+        listenAddress = "[::]";
         appendConfig = ''
           protocols:
           (
```
yields: 
```
client: must succeed: ssh -4 -p 443 -i /etc/sshKey -o StrictHostKeyChecking=accept-new server 'touch /tmp/foo'
client # ssh: connect to host server port 443: Connection refused
client: output:
```
