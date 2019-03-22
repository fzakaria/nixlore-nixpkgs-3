From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/elastic-apm-server: init
Date: Fri, 22 Mar 2019 18:03:53 +0000
Message-ID: <57995.rc268282051@nixpkgs.nixlore.dev>
In-Reply-To: <57995.patch.d798941403c4@nixpkgs.nixlore.dev>
References: <57995@nixpkgs.nixlore.dev> <57995.patch.d798941403c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57995#discussion_r268282051
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/elastic-apm-server/default.nix b/pkgs/servers/misc/elastic-apm-server/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +
> +  passthru = { inherit enableUnfree; };
> +
> +  meta = {
> +    description = "Open Source Application Performance Monitoring";
> +    license = if enableUnfree then licenses.elastic else licenses.asl20;
> +    platforms = platforms.unix;

`homepage` missing
