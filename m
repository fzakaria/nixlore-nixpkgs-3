From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: stop relying on /etc/NIXOS in switch-to-configuration and nixos-enter
Date: Tue, 29 Dec 2026 19:31:11 +0000
Message-ID: <608883.rc5090194551@nixpkgs.nixlore.dev>
In-Reply-To: <608883.rc5090129810@nixpkgs.nixlore.dev>
References: <608883@nixpkgs.nixlore.dev> <608883.rc5090129810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608883#discussion_r5090194551
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229193111.i2esYBMtdeZnOfqupCd3wuabHHg9EZMM68YdcmRQVaI@z>

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -230,6 +230,15 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
>      }))
>  }
> 
> +/// Whether os-release describes NixOS or a derivative of it.
> +fn is_nixos(os_release: &HashMap<String, String>) -> bool {
> +    ["ID", "ID_LIKE"]

It does do that. That's what `split_whitespace` is doing
