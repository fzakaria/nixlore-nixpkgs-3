From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tiny Mouse Cursor in with HiDPI screen in clion/intellij/...
Date: Mon, 05 Jan 2026 11:48:53 +0000
Message-ID: <45942.c3710109168@nixpkgs.nixlore.dev>
In-Reply-To: <45942@nixpkgs.nixlore.dev>
References: <45942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45942#issuecomment-3710109168
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> configure this automatically

@louwers JVM options is stored under `~/.config/JetBrains/IntelliJIdea2025.2/idea64.vmoptions`, so you can symlink this file to nix store via [home-manager](https://nix-community.github.io/home-manager/options.xhtml#opt-xdg.configFile):
```nix
{ pkgs, lib, ... }:

{
  xdg.configFile."JetBrains/IntelliJIdea${lib.versions.majorMinor pkgs.jetbrains.idea.version}/idea64.vmoptions".text = ''
    # https://github.com/NixOS/nixpkgs/issues/45942#issuecomment-3694526620
    -Dawt.toolkit.name=WLToolkit
  '';
}
```
If you're not using home-manager, you may use [`systemd-tmpfiles`](https://www.freedesktop.org/software/systemd/man/259/tmpfiles.d.html) with NixOS module options:
```nix
{ pkgs, lib, ... }:

let
  name = "idea-jvm-options";
  version = lib.versions.majorMinor pkgs.jetbrains.idea.version;
  path = "/home/USER/.config/JetBrains/IntelliJIdea${version}/idea64.vmoptions";
in
{
  systemd.tmpfiles.settings.${name}.${path}."L+".argument = pkgs.writeText name ''
    # https://github.com/NixOS/nixpkgs/issues/45942#issuecomment-3694526620
    -Dawt.toolkit.name=WLToolkit
  '';
}
```
