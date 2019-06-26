From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Mermaid and mmdc
Date: Wed, 26 Jun 2019 08:44:35 +0000
Message-ID: <60057.c505781308@nixpkgs.nixlore.dev>
In-Reply-To: <60057@nixpkgs.nixlore.dev>
References: <60057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60057#issuecomment-505781308
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthew-piziak I was able to build mermaid.cli off-tree.

Create a `node-packages.json` (do that preferably in separate directory called `mermaid`):
```
[
    "mermaid",
    "mermaid.cli"
]
```
Run `nix-shell -p nodePackages.node2nix --nodejs10 -i node-packages.json` to generate `default.nix`, `node-packages.nix` and `node-env.nix`.

Then create a wrapper package:
```
let 
  nixpkgs = ...;
  mermaidCli = (import ./mermaid/default.nix { pkgs = nixpkgs; })."mermaid.cli";
in mermaidCli.overrideAttrs (sup: {
            nativeBuildInputs = sup.nativeBuildInputs or [] ++ [
                nixpkgs.makeWrapper nixpkgs.which
            ];

            PUPPETEER_SKIP_CHROMIUM_DOWNLOAD = 1;

            nixpkgsChromePuppeteerConfig = nixpkgs.writeText "puppeteerConfig.json" ''
                { "executablePath": "${nixpkgs.chromium}/bin/chromium" }
            '';

            postInstall = sup.postInstall or "" + ''
                mv $out/bin/mmdc $out/bin/mmdc-script
                NODE=$(readlink -f $(which node))
                cat > $out/bin/mmdc <<EOF
                #!/usr/bin/env bash
                exec $NODE $out/bin/mmdc-script -p $nixpkgsChromePuppeteerConfig "\$@"
                EOF
                chmod +x $out/bin/mmdc
            '';
});
```
This was enough to work with `asciidoctor-diagrams`.
