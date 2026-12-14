From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlog: init at 15; nixos/tlog: init module
Date: Mon, 14 Dec 2026 12:45:05 +0000
Message-ID: <571777.rc4913157414@nixpkgs.nixlore.dev>
In-Reply-To: <571777.patch.ec4abe7cc4b9@nixpkgs.nixlore.dev>
References: <571777@nixpkgs.nixlore.dev> <571777.patch.ec4abe7cc4b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571777#discussion_r4913157414
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214124505.jiW6eQdvJ6xsorWZgkyNCZIcL0C79wF4QcHODKGYFUc@z>

> diff --git a/pkgs/by-name/tl/tlog/package.nix b/pkgs/by-name/tl/tlog/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      All tlog binaries refuse to start unless their system-wide
> +      configuration exists in /etc/tlog (tlog-rec.conf, tlog-rec-session.conf
> +      and tlog-play.conf). On NixOS, enable `programs.tlog`, which provides
> +      these files and the setuid tlog-rec-session wrapper; elsewhere, create
> +      them (an empty JSON object `{}` is a valid configuration).
> +    '';
> +    homepage = "https://github.com/Scribery/tlog";
> +    changelog = "https://github.com/Scribery/tlog/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Scribery/tlog/releases/tag/${finalAttrs.src.tag}";
```
