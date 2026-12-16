From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apery: unbreak src, correct updateScript to bump cargoHash
Date: Wed, 16 Dec 2026 20:39:44 +0000
Message-ID: <603374.rc4952888254@nixpkgs.nixlore.dev>
In-Reply-To: <603374.patch.658379e19729@nixpkgs.nixlore.dev>
References: <603374@nixpkgs.nixlore.dev> <603374.patch.658379e19729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603374#discussion_r4952888254
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216203944.P4voykp6KqYzFuzZO1KDVgJ0kVzmPRnkEwP7llYTzZ8@z>

> diff --git a/pkgs/by-name/ap/apery/package.nix b/pkgs/by-name/ap/apery/package.nix
> @@ -15,9 +16,9 @@ rustPlatform.buildRustPackage {
> [...]
>      repo = "apery_rust";
>      rev = "8e64bc427bff033a38f1b60b9013ad2d62f88db7";
> -    hash = "sha256-Y8IBZISutXNgbuc7/qhNoiwYDCP6M9ukhu48t3oZM18=";
> -    # The submodule includes evaluation files for the installCheckPhase
> -    fetchSubmodules = true;
> +    hash = "sha256-r1+Pjy0RtmdO6SV0gJAMCZF3tN4I9mRcgHfWyN0KWgk=";
> +    # The bitbucket.org submodule returns HTTP 410 and is only used for installCheckPhase
> +    fetchSubmodules = false;

No need to specify `fetchSubmodules = false`: that's the default. I think the comment here more usefully belongs alongside wherever we unpack the replacement for the submodule.
