From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Thu, 05 Jul 2018 11:31:59 +0000
Message-ID: <42937.rc200319480@nixpkgs.nixlore.dev>
In-Reply-To: <42937.patch.6c857b7f7023@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev> <42937.patch.6c857b7f7023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#discussion_r200319480
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/holochain-go/default.nix b/pkgs/servers/holochain-go/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = {
> +    description = "core implementation of validating DHT dApps in go";
> +    longDescription = "Holographic storage for distributed applications -- a validating monotonic DHT backed by authoritative hashchains for data provenance";
> +    homepage = "https://holochain.org/";
> +    downloadPage = "https://developer.holochain.org/";
> +    license = stdenv.lib.licenses.gpl3;
> +    maintainers = with stdenv.lib.maintainers; [ gavin ];
> +    platforms = stdenv.lib.platforms.all;

if `platforms` is not set it will default to `go.meta.platforms` which is probably what you want.
