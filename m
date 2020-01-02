From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corerad: init at v0.1.4
Date: Thu, 02 Jan 2020 15:00:12 +0000
Message-ID: <76825.rc362502314@nixpkgs.nixlore.dev>
In-Reply-To: <76825.rc362495328@nixpkgs.nixlore.dev>
References: <76825@nixpkgs.nixlore.dev> <76825.rc362495328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76825#discussion_r362502314
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/corerad/default.nix b/pkgs/tools/networking/corerad/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mdlayher";
> +    repo = "corerad";
> +    rev = "v${version}";
> +    sha256 = "02zx8h298x4c5zgj25l8l9m8a2ygj2bafvzh7hj7c6qifir7pamb";
> +  };
> +
> +  modSha256 = "036b0cqj9ssmcjdvrxvibzchdc3cyxbj868fyv5z81b53xlqn3np";

Interestingly, your hash also seems to work. I wonder if I got a cache into a bad state somehow. Will apply this, thanks.

```
[matt@routnerr-2:~/src/nixpkgs]$ git diff
diff --git a/pkgs/tools/networking/corerad/default.nix b/pkgs/tools/networking/corerad/default.nix
index beac60dbb96..992f5c4365a 100644
--- a/pkgs/tools/networking/corerad/default.nix
+++ b/pkgs/tools/networking/corerad/default.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
     sha256 = "02zx8h298x4c5zgj25l8l9m8a2ygj2bafvzh7hj7c6qifir7pamb";
   };
 
-  modSha256 = "036b0cqj9ssmcjdvrxvibzchdc3cyxbj868fyv5z81b53xlqn3np";
+  modSha256 = "0cfjsiiiff0k1v5j837s4jbp02snqrmv08grm69b3wjhr4145886";
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/mdlayher/corerad";

[matt@routnerr-2:~/src/nixpkgs]$ nix-build -A corerad
/nix/store/v9ccf7jf95da4vfv83prbm046b938lf4-corerad-0.1.1

[matt@routnerr-2:~/src/nixpkgs]$ ./result/bin/corerad -h
Usage of ./result/bin/corerad:
  -c string
        path to configuration file (default "corerad.toml")
  -init
        write out a default configuration file to "corerad.toml" and exit
```
