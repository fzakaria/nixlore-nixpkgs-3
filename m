From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.reditorsupport.r: prefer R from PATH
Date: Thu, 13 Aug 2026 20:06:00 +0000
Message-ID: <549025.rc3778715802@nixpkgs.nixlore.dev>
In-Reply-To: <549025.patch.60a618b537b8@nixpkgs.nixlore.dev>
References: <549025@nixpkgs.nixlore.dev> <549025.patch.60a618b537b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549025#discussion_r3778715802
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260813200600.-xCRWZud8DyLPArIt9xKXg2j6nRb2Wmvlu3yF0QnDgU@z>

> diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
> @@ -23,11 +36,10 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
>    postInstall = ''
>      cd "$out/$installPrefix"
> -    jq '.contributes.configuration.properties."r.rpath.mac".default = "${lib.getExe' R "R"}"' package.json | sponge package.json
> -    jq '.contributes.configuration.properties."r.rpath.linux".default = "${lib.getExe' R "R"}"' package.json | sponge package.json
> -    jq '.contributes.configuration.properties."r.rterm.mac".default = "${lib.getExe radian}"' package.json | sponge package.json
> -    jq '.contributes.configuration.properties."r.rterm.linux".default = "${lib.getExe radian}"' package.json | sponge package.json
> -    jq '.contributes.configuration.properties."r.libPaths".default = [ "${languageserver}/library" ]' package.json | sponge package.json
> +    jq '.contributes.configuration.properties."r.rpath.mac".default = "${rPathFirst}"' package.json | sponge package.json

If this is a pattern you're planning to establish vscode-extensions-wide, then consider inlining the `lib.getExe'` logic into the helper.

```suggestion
    jq '.contributes.configuration.properties."r.rpath.mac".default = "${getFromPathOrExe R' "R"}"' package.json | sponge package.json
```
