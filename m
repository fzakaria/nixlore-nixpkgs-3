From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.reditorsupport.r: prefer R from PATH
Date: Thu, 13 Aug 2026 20:08:04 +0000
Message-ID: <549025.rc3778728686@nixpkgs.nixlore.dev>
In-Reply-To: <549025.patch.60a618b537b8@nixpkgs.nixlore.dev>
References: <549025@nixpkgs.nixlore.dev> <549025.patch.60a618b537b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549025#discussion_r3778728686
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260813200804._R3m7cKNumorr4YfuMapqPNdQXmhqjgOeljMvma671k@z>

> diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
> @@ -1,15 +1,28 @@
> [...]
> +  rWithLanguageServer = rWrapper.override { packages = [ languageserver ]; };
> +  preferPath =
> +    name: fallback:
> +    writeShellScript "${name}-path-first" ''
> +      if command -v ${name} > /dev/null 2>&1; then
> +        exec ${name} "$@"
> +      fi
> +      exec ${fallback} "$@"

```suggestion
      if command -v ${lib.escapeShellArg name} > /dev/null 2>&1; then
        exec ${lib.escapeShellArg name} "$@"
      fi
      exec ${lib.escapeShellArg fallback} "$@"
```

Would it also perhaps make sense to set `-a` in `exec`?
