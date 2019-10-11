From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.3.1 -> 1.4.0
Date: Fri, 11 Oct 2019 16:25:04 +0000
Message-ID: <70469.rc334073138@nixpkgs.nixlore.dev>
In-Reply-To: <70469.rc334026096@nixpkgs.nixlore.dev>
References: <70469@nixpkgs.nixlore.dev> <70469.rc334026096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70469#discussion_r334073138
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -562,6 +571,20 @@ in {
>            The list of identity servers trusted to verify third party identifiers by this server.
>          '';
>        };
> +      account_threepid_delegates_email = mkOption {

No, those should be nested: `account_threepid_delegates.email` and `account_threepid_delegates.msisdn`.
