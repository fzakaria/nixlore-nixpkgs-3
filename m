From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: stop relying on /etc/NIXOS in switch-to-configuration and nixos-enter
Date: Tue, 29 Dec 2026 19:25:35 +0000
Message-ID: <608883.rc5090129810@nixpkgs.nixlore.dev>
In-Reply-To: <608883.patch.50841e63ae3e@nixpkgs.nixlore.dev>
References: <608883@nixpkgs.nixlore.dev> <608883.patch.50841e63ae3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608883#discussion_r5090129810
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229192535.M82yFtzpMobvroGh7m2ocogM56CnttyoYwoKstp8vsU@z>

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs
> @@ -230,6 +230,15 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
>      }))
>  }
> 
> +/// Whether os-release describes NixOS or a derivative of it.
> +fn is_nixos(os_release: &HashMap<String, String>) -> bool {
> +    ["ID", "ID_LIKE"]

It seems that a more proper check for `ID_LIKE` would be if `"nixos"` appears at all in that key's value, at least according to https://man7.org/linux/man-pages/man5/os-release.5.html
