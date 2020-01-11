From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Sat, 11 Jan 2020 10:48:21 +0000
Message-ID: <77507.rc365514027@nixpkgs.nixlore.dev>
In-Reply-To: <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev> <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#discussion_r365514027
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -197,8 +197,127 @@ in {
> [...]
> +      # branch "tor-browser-68.4.1esr-9.0-1-slnos"
> +      rev   = "04e6899d28554656b18be5e02bfe58d4e430161b";
> +      fetchSubmodules = true;
> +      sha256 = "0vzkrs69agq4v89hz05mbz70hdh05qjf5z5j5i0ynkvn5n4a1w9f";
> +    };
> +
> +    # tor-browser versions > 9.0 integrate tor-launcher and tor-button, which this derivation does not need
> +    # but disabling it with the following configure flag does not actually work, hence the rather hacky patch

Could we add link to an upstream issue here?
