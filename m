From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-desktop: init at 19.39161.1
Date: Wed, 02 Dec 2026 04:42:23 +0000
Message-ID: <587988.rc4764835156@nixpkgs.nixlore.dev>
In-Reply-To: <587988.rc4762330571@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev> <587988.rc4762330571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988#discussion_r4764835156
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202044223.OrhhPKINfzbrdPZgI3_NbNzEt36PGvVTN7hbTab-tP8@z>

> diff --git a/pkgs/by-name/cl/claude-desktop/package.nix b/pkgs/by-name/cl/claude-desktop/package.nix
> @@ -0,0 +1,281 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +  # The upstream binaries are already stripped
> +  dontStrip = true;

They don't break anything. But after checking I found that dontConfigure and dontBuild change nothing. Should I remove them to keep the package lean?
