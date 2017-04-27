From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Implement aria2 service for controlling a daemon via rpc.
Date: Thu, 27 Apr 2017 12:39:08 +0000
Message-ID: <25181.rc113684396@nixpkgs.nixlore.dev>
In-Reply-To: <25181.patch.31c4498a471f@nixpkgs.nixlore.dev>
References: <25181@nixpkgs.nixlore.dev> <25181.patch.31c4498a471f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25181#discussion_r113684396
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +    systemd.services.aria2 = {
> +      description = "aria2 Service";
> +      after = [ "local-fs.target" "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        mkdir -m 0770 -p "${homeDir}"
> +				chown aria2:aria2 "${homeDir}"

Indentation seems to be broken in `preStart`.
