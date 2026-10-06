From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.24.8
Date: Tue, 06 Oct 2026 12:53:42 +0000
Message-ID: <567590.rc4195493130@nixpkgs.nixlore.dev>
In-Reply-To: <567590.patch.c272a05ba83c@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.patch.c272a05ba83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4195493130
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006125342.T2G7JSmQhbvtr2F-IE5trjj3Pid_rCrNkajRqysZwJ4@z>

> diff --git a/pkgs/by-name/mc/mcp-atlassian/package.nix b/pkgs/by-name/mc/mcp-atlassian/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    versionCheckHook
> +  ];
> +
> +  enabledTestPaths = [ "tests/unit" ];
> +
> +  preCheck = ''
> +    export HOME="$TMPDIR"
> +  '';

use `writableTmpDirAsHomeHook` instead.
