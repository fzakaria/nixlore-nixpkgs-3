From: "domWalters" <domWalters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: fails to launch when `withOpenASAR = true;` on aarch64-darwin
Date: Mon, 14 Dec 2026 18:24:03 +0000
Message-ID: <576232.c7709474292@nixpkgs.nixlore.dev>
In-Reply-To: <576232@nixpkgs.nixlore.dev>
References: <576232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576232#issuecomment-7709474292
X-GitHub-Login: domWalters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214182403.AhDitacJ6gDDB5jJKtpIU7S02ZKHLOH4zaqZ4vAKSAU@z>

Used LLM and it wrote this:

```nix
nixpkgs.overlays = [
            (self: super: {
                # Discord 1.0.171+ needs these in build_info.json to find its
                # staged modules when updates are disabled.
                # https://github.com/NixOS/nixpkgs/issues/587050
                discord = super.discord.override {
                    unwrappedDiscord = super.discord.unwrappedDiscord.overrideAttrs (old: {
                        nativeBuildInputs = old.nativeBuildInputs ++ [ self.jq ];
                        postInstall = (old.postInstall or "") + ''
                            for app in $out/opt/*/; do
                                jq --arg root "''${app}modules" \
                                    '. + { disableUpdater: true, localModulesRoot: $root }' \
                                    "$app/resources/build_info.json" > build_info.json
                                install -m444 build_info.json "$app/resources/build_info.json"
                            done
                        '';
                    });
                };
            })
        ];
```

Suggested that it's due to how discord changed how it packages itself for non-updating installs. Adding this to my config resolved the issue.

The fix appears to have been implemented for the `discord-canary` package but not yet for `discord`.
