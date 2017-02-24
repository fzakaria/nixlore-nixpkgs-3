From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: init at 1.4.7
Date: Fri, 24 Feb 2017 20:24:23 +0000
Message-ID: <23080.rc103025773@nixpkgs.nixlore.dev>
In-Reply-To: <23080.rc102997215@nixpkgs.nixlore.dev>
References: <23080@nixpkgs.nixlore.dev> <23080.rc102997215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23080#discussion_r103025773
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # src = fetchgit {
> +  #   url = "git://github.com/linode/cli";
> +  #   rev = "8d475f3ff161b64dbe1aff167897974f92475a3c"; 
> +  #   sha256 = "1c24c7n3fq9c3yibw1i4zlk3hdcjaqcd5cq4kvvw4hfg2l3w6a21";
> +  # };
> +
> +  # Has no docs output
> +  outputs = [ "out" ];

The default outputs appears to contain "devdoc" at well which caused this build to fail.
