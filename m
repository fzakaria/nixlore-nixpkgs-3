From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide get rid of go 1.12
Date: Tue, 24 Mar 2020 10:52:35 +0000
Message-ID: <83253.rc397061930@nixpkgs.nixlore.dev>
In-Reply-To: <83253.patch.f3c7f2facf04@nixpkgs.nixlore.dev>
References: <83253@nixpkgs.nixlore.dev> <83253.patch.f3c7f2facf04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83253#discussion_r397061930
X-GitHub-Login: nh2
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

Could this have a comment by what means one discovers what has to go in here?
