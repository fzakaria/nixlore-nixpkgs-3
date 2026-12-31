From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misterdownloadmanager: init at 0.6.1
Date: Thu, 31 Dec 2026 13:43:38 +0000
Message-ID: <607250.rc5109624770@nixpkgs.nixlore.dev>
In-Reply-To: <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
References: <607250@nixpkgs.nixlore.dev> <607250.patch.826f2743fb63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607250#discussion_r5109624770
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231134338.UdbjbGbL91ZHD59wq6X7224a7M_Ym4NMYLYP-OEkYrk@z>

> diff --git a/pkgs/by-name/mi/misterdownloadmanager/package.nix b/pkgs/by-name/mi/misterdownloadmanager/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +        if has_own {
> +            return None;
> +        }
> +        installed(name)
> +    }' \
> +        'pub(crate) fn without_own(name: &str, _has_own: bool) -> Option<Installed> {
> +        installed(name)
> +    }'

Any reason not to use Nix-provided helpers entirely and disable MDM's own helper installation and updates? Implementing this would improve reproducibility and ensure all runtime dependencies are managed by Nix.
