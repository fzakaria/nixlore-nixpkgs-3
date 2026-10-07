From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcp-atlassian: init at 0.25.2
Date: Wed, 07 Oct 2026 04:54:13 +0000
Message-ID: <567590.rc4203186888@nixpkgs.nixlore.dev>
In-Reply-To: <567590.rc4202304397@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev> <567590.rc4202304397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590#discussion_r4203186888
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261007045413.DxmNWPF5J3XVkMpGYw22xqVzTSe5JMUohS9XxcU-gmw@z>

> diff --git a/pkgs/development/python-modules/markdown-to-confluence/default.nix b/pkgs/development/python-modules/markdown-to-confluence/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    requests
> +    truststore
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "cattrs"
> +    "orjson"
> +    "pymdown-extensions"

Good point, I think the `cattrs` is in fact no longer needed, it was recently updated in `nixpkgs`. I'll review the rest. (At least `cattrs` here causes a massive rebuild and is very annoying to update therefore.)
