From: "yangm97" <yangm97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Copilot's static-PIE tgrep binary segfaults after autoPatchelfHook adds RUNPATH
Date: Thu, 17 Dec 2026 20:37:49 +0000
Message-ID: <593403.c7820210182@nixpkgs.nixlore.dev>
In-Reply-To: <593403@nixpkgs.nixlore.dev>
References: <593403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593403#issuecomment-7820210182
X-GitHub-Login: yangm97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing as applying the PR for this fix triggered a rebuild of everything (as you would expect since it changes `autoPatchelf`) I slopped away a very ugly workaround, for anyone interested: 

```
            (final: prev: {
              vscode =
                let
                  vscode = prev.vscode;
                  copilotTgrep = prev.fetchurl {
                    name = "copilot-tgrep-1.0.73";
                    url = "https://unpkg.com/@github/copilot-linux-x64@1.0.73/tgrep/bin/linux-x64/tgrep";
                    hash = "sha256-HfweGALqXJZNmnRHNcsuYAcIk8bUCKqhrTpzy+XFamk=";
                  };
                in
                if prev.stdenv.hostPlatform.system == "x86_64-linux" then
                  prev.runCommand "${vscode.name}-with-copilot-tgrep" {
                    inherit (vscode) version meta;
                    nativeBuildInputs = [ prev.findutils ];
                  } ''
                    mkdir -p "$out"
                    cp -a ${vscode}/. "$out/"
                    chmod -R u+w "$out"

                    if [ -z "$(find "$out" -type f -name tgrep -print -quit)" ]; then
                      echo "No bundled tgrep executables found in ${vscode}" >&2
                      exit 1
                    fi

                    find "$out" -type f -name tgrep \
                      -exec install -m755 ${copilotTgrep} {} \;
                  ''
                else
                  vscode
                ;
            })
```
