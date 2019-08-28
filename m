From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 28 Aug 2019 22:50:36 +0000
Message-ID: <67617.rc318824564@nixpkgs.nixlore.dev>
In-Reply-To: <67617.patch.b047ec51734c@nixpkgs.nixlore.dev>
References: <67617@nixpkgs.nixlore.dev> <67617.patch.b047ec51734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67617#discussion_r318824564
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    wrapProgram $out/bin/kcc --prefix PATH : ${ lib.makeBinPath [ p7zip ]} "''${qtWrapperArgs[@]}"
> +  '' else "";
> +
> +  meta = {
> +    description = "Python app to convert comic/manga files or folders to EPUB, Panel View MOBI or E-Ink optimized CBZ";
> +    homepage = "https://kcc.iosphe.re";
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ dawidsowa ];

```suggestion
    maintainers = with maintainers; [ dawidsowa ];
```
