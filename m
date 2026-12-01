From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Tue, 01 Dec 2026 17:52:48 +0000
Message-ID: <582923.rc4758482697@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.cc4276d44ea4@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.cc4276d44ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4758482697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201175248.JrXpCXnl3CPsK-6DfJ-dxyHcGh1MzyK-oeacUNjRjwg@z>

> diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  # The manifest pins the client release the integration was built against, but
> +  # the server and this integration release independently.
> +  ignoreVersionRequirement = [ "hassette-client" ];
> +
> +  # The suite mocks the client, so it needs no running server, but it does need
> +  # `pytest-homeassistant` (the harness upstream moved to), which nixpkgs does
> +  # not carry yet.
> +  doCheck = false;

We have that now in tree
