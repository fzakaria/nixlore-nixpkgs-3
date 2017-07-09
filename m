From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install intellij even though it's present in nixpkgs
Date: Sun, 09 Jul 2017 06:19:30 +0000
Message-ID: <27234.c313901748@nixpkgs.nixlore.dev>
In-Reply-To: <27234@nixpkgs.nixlore.dev>
References: <27234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27234#issuecomment-313901748
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output of `nix-env -qaP --arg config {} | grep jetbrains`:
```
nixos.jetbrains.idea14-community                                idea-community-14.1.7
nixos.jetbrains.idea-community                                  idea-community-2017.1.3
nixos.jetbrains.pycharm-community                               pycharm-community-2017.1.3
```

Output of `nix-env -qaP --arg config '{ allowUnfree = true; }' | grep jetbrains`:
```
nixos.jetbrains.clion                                           clion-2016.3.3
nixos.jetbrains.datagrip                                        datagrip-2016.3.2
nixos.jetbrains.idea14-community                                idea-community-14.1.7
nixos.jetbrains.idea-community                                  idea-community-2017.1.3
nixos.jetbrains.idea14-ultimate                                 idea-ultimate-14.1.7
nixos.jetbrains.idea15-ultimate                                 idea-ultimate-15.0.6
nixos.jetbrains.idea-ultimate                                   idea-ultimate-2017.1.4
nixos.jetbrains.phpstorm10                                      phpstorm-10.0.4
nixos.jetbrains.phpstorm                                        phpstorm-2017.1.4
nixos.jetbrains.pycharm-community                               pycharm-community-2017.1.3
nixos.jetbrains.pycharm-professional                            pycharm-professional-2017.1.3
nixos.jetbrains.ruby-mine                                       ruby-mine-2016.3.1
nixos.jetbrains.ruby-mine7                                      ruby-mine-7.1.5
nixos.jetbrains.ruby-mine8                                      ruby-mine-8.0.4
nixos.jetbrains.webstorm10                                      webstorm-10.0.5
nixos.jetbrains.webstorm11                                      webstorm-11.0.4
nixos.jetbrains.webstorm                                        webstorm-2017.1.4
```

So, it definitely seems like something is wrong with my config; I tried `nix-env -i  nixos.jetbrains.idea-community`, but it told my that it matched no derivations again. I searched through my nix config directory (I have a number of modules) for instances of 'pkgs' to see if anything looked suspicious, but the only thing other than accepting pkgs as an argument or referencing items in the pkgs set (ie `pkgs.something` or `with pkgs`) is allowing unfree packages.

I've modified NIX_PATH so that some packages I can reference packages I'm working on as 'saffpkgs'. I don't think this should be causing the bug, but here's the current value just in case:
`saffpkgs=/usr/pkgs:saffpkgs=/usr/pkgs:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels`
