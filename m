From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] watchexec: darwin support
Date: Mon, 10 Sep 2018 21:35:50 +0000
Message-ID: <46313.rc216480980@nixpkgs.nixlore.dev>
In-Reply-To: <46313.rc216166337@nixpkgs.nixlore.dev>
References: <46313@nixpkgs.nixlore.dev> <46313.rc216166337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46313#discussion_r216480980
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/watchexec/default.nix b/pkgs/tools/misc/watchexec/default.nix
> @@ -1,17 +1,24 @@
> [...]
> +  '';
>  
>    src = fetchFromGitHub {
>      owner = "watchexec";
>      repo = "watchexec";
>      rev = version;
> -    sha256 = "0zp5s2dy5zbar0virvy1izjpvvgwbz7rvjmcy6bph6rb5c4bhm70";
> +    sha256 = "1jib51dbr6s1iq21inm2xfsjnz1730nyd3af1x977iqivmwdisax";

I can't reproduce this hash.

```
$ nix-build -A watchexec.src --check                                                                                                                                                                                                                                /src/nixpkgs
these paths will be fetched (0.02 MiB download, 0.11 MiB unpacked):
  /nix/store/gh84q49b42kmj94290sswvgcxd648whn-source
copying path '/nix/store/gh84q49b42kmj94290sswvgcxd648whn-source' from 'https://cache.nixos.org'...
checking outputs of '/nix/store/lg5sa2bwasp43vhdxw5kaqav148gf3y6-source.drv'...

trying https://github.com/watchexec/watchexec/archive/1.9.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   126    0   126    0     0    115      0 --:--:--  0:00:01 --:--:--   115
100 30620    0 30620    0     0  12267      0 --:--:--  0:00:02 --:--:-- 25537
unpacking source archive /private/tmp/nix-build-source.drv-0/1.9.0.tar.gz
warning: rewriting hashes in '/nix/store/gh84q49b42kmj94290sswvgcxd648whn-source'; cross fingers
fixed-output derivation produced path '/nix/store/7r3rf4dz5cx81qnaiybypbp9nwzcbp2n-source' with sha256 hash '0zp5s2dy5zbar0virvy1izjpvvgwbz7rvjmcy6bph6rb5c4bhm70' instead of the expected hash '1jib51dbr6s1iq21inm2xfsjnz1730nyd3af1x977iqivmwdisax'
error: build of '/nix/store/lg5sa2bwasp43vhdxw5kaqav148gf3y6-source.drv' failed
```
