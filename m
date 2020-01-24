From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zodb: fix compatibility with transaction 3.0
Date: Fri, 24 Jan 2020 21:53:26 +0000
Message-ID: <78443.rc370859154@nixpkgs.nixlore.dev>
In-Reply-To: <78443.patch.a2f580cc5fbb@nixpkgs.nixlore.dev>
References: <78443@nixpkgs.nixlore.dev> <78443.patch.a2f580cc5fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78443#discussion_r370859154
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zodb/default.nix b/pkgs/development/python-modules/zodb/default.nix
> @@ -23,6 +24,14 @@ buildPythonPackage rec {
>        sha256 = "20155942fa326e89ad8544225bafd74237af332ce9d7c7105a22318fe8269666";
>      };
>  
> +    patches = [
> +      # Compatibility with transaction v3.0
> +      (fetchpatch {
> +        url = "https://github.com/zopefoundation/ZODB/commit/0adcc6877f690186c97cc5da7e13788946d5e0df.patch";
> +        sha256 = "122d6wkzgni704mifvgl1qzv353a6l6irlizhjkhmfqhpa05l3nh";

fetchpatch will do some normalization
```suggestion
        sha256 = "1zmbgm7r36nj5w7icpinp61fm81svh2wk213pzr3l0jxzr9i5qi4";
```

```
$ nix-build ./nixpkgs/ -A python3Packages.zodb
these derivations will be built:
  /nix/store/48dd5z5xgvybramnpn87369ck3sc98vy-0adcc6877f690186c97cc5da7e13788946d5e0df.patch.drv
  /nix/store/n4pia2rqck73304yffpid8kw8j608ybc-python3.7-ZODB-5.5.1.drv
building '/nix/store/48dd5z5xgvybramnpn87369ck3sc98vy-0adcc6877f690186c97cc5da7e13788946d5e0df.patch.drv'...

trying https://github.com/zopefoundation/ZODB/commit/0adcc6877f690186c97cc5da7e13788946d5e0df.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  7700    0  7700    0     0  45029      0 --:--:-- --:--:-- --:--:-- 45029
hash mismatch in fixed-output derivation '/nix/store/jzjpsk69j1nbwczjdpbra9gxcmx71zpx-0adcc6877f690186c97cc5da7e13788946d5e0df.patch':
  wanted: sha256:122d6wkzgni704mifvgl1qzv353a6l6irlizhjkhmfqhpa05l3nh
  got:    sha256:1zmbgm7r36nj5w7icpinp61fm81svh2wk213pzr3l0jxzr9i5qi4
cannot build derivation '/nix/store/n4pia2rqck73304yffpid8kw8j608ybc-python3.7-ZODB-5.5.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/n4pia2rqck73304yffpid8kw8j608ybc-python3.7-ZODB-5.5.1.drv' failed
```
