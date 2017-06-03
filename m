From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightdm: allow cursor theme customisation. [WIP]
Date: Sat, 03 Jun 2017 19:43:39 +0000
Message-ID: <25974.c305997110@nixpkgs.nixlore.dev>
In-Reply-To: <25974@nixpkgs.nixlore.dev>
References: <25974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25974#issuecomment-305997110
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Playing with this some more using `default/index.theme` could work for setting the theme:

1. Add the following the `environment.systemPackages`:

    ```
    (pkgs.callPackage ({ stdenv }: stdenv.mkDerivation {
      name = "global-cursor-theme";
      unpackPhase = "true";
      outputs = [ "out" ];
      installPhase = ''
        mkdir -p $out/share/icons/default
        cat << EOF > $out/share/icons/default/index.theme
        [Icon Theme]
        Name=Default
        Comment=Default Cursor Theme
        Inherits=Oxygen_Blue
        EOF
      '';
    }) {})
    ```
2. Make sure the cursor theme that's being `Inherits`'ed from is installed system wide.
3. Tweak `XCURSOR_PATH` in  ` nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix` as per this PR sans `lib.optionalString` and set it to `/run/current-system/sw/share/icons/`

As I understand it would have the benefit of setting the theme for applications too though would still leave the issue of setting the size.
