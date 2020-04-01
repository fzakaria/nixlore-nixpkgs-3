From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 02:39:51 +0000
Message-ID: <61253.rc401323909@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.c2fb88c4848d@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.c2fb88c4848d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401323909
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio-ffmpeg/default.nix b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
> @@ -1,22 +1,69 @@
> [...]
> -    sha256 = "1hnn00xz9jyksnx1g0r1icv6ynbdnxq4cfnmb58ikg6ymi20al18";
> -    inherit pname version;
> +  # pypi does not contain tests, using github sources instead
> +  src = fetchFromGitHub {
> +    owner = "imageio";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256:0yv47kn0ng58638dkl75ih6dfba6bsl5kh49n7m8pg35063pwcbx";

```suggestion
    sha256 = "0yv47kn0ng58638dkl75ih6dfba6bsl5kh49n7m8pg35063pwcbx";
```
