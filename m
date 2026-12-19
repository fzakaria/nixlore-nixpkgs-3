From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nolibc: init
Date: Sat, 19 Dec 2026 23:50:45 +0000
Message-ID: <402322.rc4990527937@nixpkgs.nixlore.dev>
In-Reply-To: <402322.patch.14e8d8782e84@nixpkgs.nixlore.dev>
References: <402322@nixpkgs.nixlore.dev> <402322.patch.14e8d8782e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402322#discussion_r4990527937
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nolibc/package.nix b/pkgs/by-name/no/nolibc/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      echo "Doing a running test"
> +      ./hello-world
> +    '';
> +
> +  meta = {
> +    description = "Libc alternative for minimal programs with very limited requirements";
> +    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/nolibc/linux-nolibc.git";
> +    license = lib.licenses.mit; # Actually LGPL-2.1 OR MIT

```suggestion
    license = with lib.licenses; OR [ lgpl21 mit ];
```
Seems cleaner like this? (non-blocking nitpick)
