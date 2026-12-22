From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad-mcp-server: init at 2.10.0
Date: Tue, 22 Dec 2026 01:31:32 +0000
Message-ID: <605735.rc5010403576@nixpkgs.nixlore.dev>
In-Reply-To: <605735.rc5009302349@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev> <605735.rc5009302349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735#discussion_r5010403576
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222013132.9pWmJR4S1wCVDOsHi6x2bWIHBZAuwSMpORYZPwK6Iz8@z>

> diff --git a/pkgs/development/python-modules/kicad-sch-api/default.nix b/pkgs/development/python-modules/kicad-sch-api/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    inherit (finalAttrs) version;
> +    hash = "sha256-8AH6/98XRdelLpBja+K8SuNGOQlJH/+fnUD+H3hC024=";
> +  };
> +
> +  # Besides the library, the distribution installs a generically named
> +  # top-level mcp_server module, which would collide in a Python environment
> +  # and needs fastmcp, which is broken since mcp 2.
> +  postPatch = ''

Indeed... Sorry. I decided to remove `kicad-sch-api` & `kicad-mcp-pro` from this PR. Can be added later.
