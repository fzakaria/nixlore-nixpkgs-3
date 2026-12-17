From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] robotframework-robocop: init at 9.5.1
Date: Thu, 17 Dec 2026 16:30:19 +0000
Message-ID: <600903.rc4965419644@nixpkgs.nixlore.dev>
In-Reply-To: <600903.rc4965081640@nixpkgs.nixlore.dev>
References: <600903@nixpkgs.nixlore.dev> <600903.rc4965081640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600903#discussion_r4965419644
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/robotframework-robocop/package.nix b/pkgs/by-name/ro/robotframework-robocop/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    mcp = [
> +      fastmcp
> +      pydantic
> +    ];
> +  };
> +
> +  postInstall = ''
> +    rm $out/bin/robocop-mcp

Added a comment in 876aa63: fastmcp is broken with mcp >= 2, so `robocop-mcp` fails on import. It comes back when fastmcp builds again.
