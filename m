From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swaylock-effects: init at 1.6.0
Date: Thu, 26 Mar 2020 01:03:56 +0000
Message-ID: <81306.rc398259810@nixpkgs.nixlore.dev>
In-Reply-To: <81306.patch.a80f8d47dc2f@nixpkgs.nixlore.dev>
References: <81306@nixpkgs.nixlore.dev> <81306.patch.a80f8d47dc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81306#discussion_r398259810
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-effects.nix b/pkgs/applications/window-managers/sway/lock-effects.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "swaylock-effects";
> +  version = "1.6-0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mortie";
> +    repo = "swaylock-effects";
> +    rev = "v${version}";
> +    sha256 = "11nap4xylq48pv7qaqxdcz3lbb2hyki8r996rzfzpw467mkxhsr5";

```suggestion
    sha256 = "15lshqq3qj9m3yfac65hjcciaf9zdfh3ir7hgh0ach7gpi3rbk13";
```

Looks like the hash changed, causing build to fail.
