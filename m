From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Wed, 07 Oct 2026 12:52:37 +0000
Message-ID: <567590.rc4207100049@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4195150875@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4195150875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4207100049
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007125237.JKxXhPnQduD8TMd0BOQBjyNx4Vmigque9QJIrp3-bWw@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2446,6 +2450,8 @@ with pkgs;
>  
>    marimo = with python3Packages; toPythonApplication marimo;
>  
> +  mcp-atlassian = with python3Packages; toPythonApplication mcp-atlassian;

Move `pkgs/development/python-modules/mcp-attlassian` to `pkgs/by-name/mc/mcp-attlassian` (default.nix -> package.nix) and remove the entry from `pkgs/top-level/all-packages.nix`.

> Also, where do I learn more about such best-practices?

I don't or just look at other accepted PRs or codes merged in? maybe? In this case there lots of packages match above are defined in this way.
https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+buildPythonApplication+path%3Apkgs%2Fby-name&type=code
