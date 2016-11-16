From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctl: 1.3.1 -> 1.5.0
Date: Wed, 16 Nov 2016 22:43:16 +0000
Message-ID: <20459.rc88348789@nixpkgs.nixlore.dev>
In-Reply-To: <20459.patch.561518e9ff43@nixpkgs.nixlore.dev>
References: <20459@nixpkgs.nixlore.dev> <20459.patch.561518e9ff43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20459#discussion_r88348789
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/doctl/default.nix b/pkgs/development/tools/doctl/default.nix
> @@ -2,15 +2,27 @@
> [...]
> +        -X ${t}.Patch=${patch}
> +        -X ${t}.Label=release
> +   '';
> +
>    src = fetchFromGitHub {
>      owner = "digitalocean";
>      repo = "doctl";
>      rev = "${rev}";

you can use `rev = "v${version}"` here instead:
