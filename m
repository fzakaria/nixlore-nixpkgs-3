From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Parity: ethereum client
Date: Wed, 21 Feb 2018 16:58:17 +0000
Message-ID: <35263.rc169706159@nixpkgs.nixlore.dev>
In-Reply-To: <35263.patch.442e4454bb78@nixpkgs.nixlore.dev>
References: <35263@nixpkgs.nixlore.dev> <35263.patch.442e4454bb78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35263#discussion_r169706159
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/parity/beta.nix b/pkgs/applications/altcoins/parity/beta.nix
> @@ -0,0 +1,7 @@
> +let
> +  version     = "1.9.3";
> +  sha256      = "19qyp6kafnnfhdnbq745v8zybnqizjzzc3k4701ly9hf0dvx53ka";
> +  cargoSha256 = "1vdvqs6ligp5fkw5s7v44vwqwz5dqa0ipilx0piz6swz0drilima";
> +  patches     = [ ./patches/vendored-sources-1.9.patch ];

Maybe I should just accept #34034
Probably we could add a flag to explicitly unlock git repo support. Then we know, which packages we need to fix in case there breakage in `cargo-vendor`
