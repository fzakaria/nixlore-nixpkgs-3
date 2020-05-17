From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cue: 0.1.1 -> 0.1.2
Date: Sun, 17 May 2020 07:52:54 +0000
Message-ID: <87960.rc426230067@nixpkgs.nixlore.dev>
In-Reply-To: <87960.rc426195978@nixpkgs.nixlore.dev>
References: <87960@nixpkgs.nixlore.dev> <87960.rc426195978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87960#discussion_r426230067
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cue/default.nix b/pkgs/development/tools/cue/default.nix
> @@ -2,12 +2,12 @@
> [...]
>    src = fetchgit {
>      url = "https://cue.googlesource.com/cue";
>      rev = "v${version}";
> -    sha256 = "1qbnm3qb8jz9bljw2gb5bb9g41s5lbq4xvcaj3zgi4fc3708hlji";
> +    sha256 = "0pmw7gnh4z5sbri8464rpwp3hbrz23zwig82nk9wdjkg1qahyy13";
>    };
>  
>    vendorSha256 = "12w2rxp0s3i1ck0qvp2dkg9kk6pyymycdfnfxggcyg4fjshh8afg";

Yes it's a very minor release, dependencies didn't change

If I invalidate the sha:

```
hash mismatch in fixed-output derivation '/nix/store/4ymfcgkzq9wzv7mhv501if0kcf0wvs85-cue-0.1.2-go-modules':
  wanted: sha256:12w2rxp0s3i1ck0qvp2dkg9kk6pyymycdfnfxggcyg4fjshh8a00
  got:    sha256:12w2rxp0s3i1ck0qvp2dkg9kk6pyymycdfnfxggcyg4fjshh8afg
```
