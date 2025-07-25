From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ionosctl: init at 6.10.5
Date: Fri, 25 Jul 2025 00:46:10 +0000
Message-ID: <428115.rc2229861571@nixpkgs.nixlore.dev>
In-Reply-To: <428115.patch.5fa3eb36aa97@nixpkgs.nixlore.dev>
References: <428115@nixpkgs.nixlore.dev> <428115.patch.5fa3eb36aa97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428115#discussion_r2229861571
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250725004610.4DtaC2bOF-ryC3fkKNNd6IskFZcM3QKYfBT6XO2tFhg@z>

> diff --git a/pkgs/by-name/io/ionosctl/package.nix b/pkgs/by-name/io/ionosctl/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/ionos-cloud/ionosctl/v6/internal/version.Version=${version}"
> +  ];
> +
> +  meta = with lib; {

avoid `with lib;`
