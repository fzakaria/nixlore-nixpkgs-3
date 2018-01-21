From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Sun, 21 Jan 2018 16:16:36 +0000
Message-ID: <34084.c359259905@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-359259905
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found a hacky way to write stuff to homedirs.
```nix
                system.activationScripts.crd-setup = {
                    text = ''
                        if [[ -z $(cat ${cfg.user.home}/.chrome-remote-desktop-session) ]]; then
                            # Create the file
                            echo "export $(dbus-launch)" > ${cfg.user.home}/.chrome-remote-desktop-session
                            echo "${cfg.session}" >> ${cfg.user.home}/.chrome-remote-desktop-session
                        fi
                        if [[ -z $(cat ${cfg.user.home}/.config/chrome-remote-desktop/Size) ]]; then
                            echo "${cfg.screenSize}" > ${cfg.user.home}/.config/chrome-remote-desktop/Size
                        fi
                    '';
                };
```
Is this ok?
