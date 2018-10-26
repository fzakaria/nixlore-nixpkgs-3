From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consul: 0.9.3 -> 1.3.0 with vendored UI
Date: Fri, 26 Oct 2018 17:39:31 +0000
Message-ID: <49165.rc228609759@nixpkgs.nixlore.dev>
In-Reply-To: <49165.patch.2cb7f5fb1e50@nixpkgs.nixlore.dev>
References: <49165@nixpkgs.nixlore.dev> <49165.patch.2cb7f5fb1e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49165#discussion_r228609759
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
> @@ -1,22 +1,26 @@
> [...]
> +  version = "1.3.0";
>    rev = "v${version}";
>  
>    goPackagePath = "github.com/hashicorp/consul";
>  
> +  # Note: Currently only release tags are supported, because they have the Consul UI
> +  # vendored. See
> +  #   https://github.com/NixOS/nixpkgs/pull/48714#issuecomment-433454834

Perhaps add a link to https://github.com/NixOS/nixpkgs/pull/49082  here, so people know how such a build would look like?
