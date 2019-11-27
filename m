From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenpower: init at 0.1.5
Date: Wed, 27 Nov 2019 18:42:25 +0000
Message-ID: <73814.rc351445640@nixpkgs.nixlore.dev>
In-Reply-To: <73814.patch.93c5503c2e3f@nixpkgs.nixlore.dev>
References: <73814@nixpkgs.nixlore.dev> <73814.patch.93c5503c2e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73814#discussion_r351445640
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Linux kernel driver for reading temperature, voltage(SVI2), current(SVI2) and power(SVI2) for AMD Zen family CPUs.";
> +    homepage = "https://github.com/ocerman/zenpower";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ alexbakker ];
> +    platforms = platforms.linux;
> +    broken = stdenv.lib.versionOlder kernel.version "4.14";

```suggestion
    broken = versionOlder kernel.version "4.14";
```
