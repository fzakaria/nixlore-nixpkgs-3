From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] driftmusic: 1.7.0 -> 1.8.0
Date: Tue, 29 Dec 2026 20:05:11 +0000
Message-ID: <607686.rc5090545258@nixpkgs.nixlore.dev>
In-Reply-To: <607686.patch.affdb340485c@nixpkgs.nixlore.dev>
References: <607686@nixpkgs.nixlore.dev> <607686.patch.affdb340485c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607686#discussion_r5090545258
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229200511.4oIreR0NeF-OPHQU8LrWzB3BrdcYDEfb-1_7yEcG0_s@z>

> diff --git a/pkgs/by-name/dr/driftmusic/package.nix b/pkgs/by-name/dr/driftmusic/package.nix
> @@ -32,11 +41,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
>            yt-dlp
>          ]
>        }
> +
> +    installShellCompletion --cmd drift \
> +      --bash <($out/bin/drift --completions bash) \
> +      --zsh <($out/bin/drift --completions zsh) \
> +      --fish <($out/bin/drift --completions fish)

according to your changelog:
```
- Shell completions: `drift --completions <shell>` prints a completion script
  for bash, zsh, fish, elvish or powershell.
```
and in nixpkgs, when grepping for `installShellCompletion(` we find:
```
# installShellCompletion [--cmd <name>] ([--bash|--fish|--nushell|--powershell|--zsh] [--name <name>] <path>)...
```
while I'm not sure how the function works with shells not listed there, powershell is missing so it would be nice to add it

there's no `--elvish` in nixpkgs so I'm assuming it's best not to add that
