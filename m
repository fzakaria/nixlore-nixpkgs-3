From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Wed, 25 Mar 2020 00:07:01 +0000
Message-ID: <83253.rc397535433@nixpkgs.nixlore.dev>
In-Reply-To: <83253.rc397061930@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev> <83253.rc397061930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#discussion_r397535433
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
> @@ -1,30 +1,20 @@
> [...]
> -    sha256 = "0r9wqxhgspgypvp9xdv931r8g28gjg9njdignp84rrbxljix25my";
> +    sha256 = "1q587d8aqfkwg4fymr56fnf038vkxbdqz5yilz96dzny27dhspj4";
>    };
>  
> -  preBuild = ''
> -    buildFlagsArray+=("-ldflags" "-X github.com/hashicorp/consul/version.GitDescribe=v${version} -X github.com/hashicorp/consul/version.Version=${version} -X github.com/hashicorp/consul/version.VersionPrerelease=")
> -  '';
> +  subPackages = ["." "connect/certgen"];

Interesting question - consul does something interesting (or broken) here, so if you let the default try (which is build everything) it errors due to spanning multiple modules. These are the two paths we need to build to match the binaries that were in the existing derivation. But in general, play with it until it builds is the heuristic I did. (followed by double check the same binaries are in the output).
