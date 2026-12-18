From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bluemap: fix rendering of `--help`
Date: Fri, 18 Dec 2026 07:24:09 +0000
Message-ID: <604087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604087
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bluemap --help` would earlier look like this:

`bluemap --help`
```
usage: java -jar
            ./../../../../../../nix/store/gj75nw4gfcwndbxswzscz1i9011gcpnj
            -BlueMap-5.31-cli.jar [options]

Options:
 -a,--append                    Causes log save file to be appended rather
                                than replaced.
 -b,--verbose                   Causes the web-server to log requests to
                                the console
 -c,--config <config-folder>    Sets path of the folder containing the
                                configuration-files to use (configurations
                                will be generated here if they don't
                                exist)
 -e,--fix-edges                 Forces rendering the map-edges, instead of
                                only rendering chunks that have been
                                modified since the last render
 -f,--force-render              Forces rendering everything, instead of
                                only rendering chunks that have been
                                modified since the last render
 -g,--generate-webapp           Generates the files for the web-app to the
                                folder configured in the 'webapp.conf'
                                file
 -h,--help                      Displays this message
 -l,--log-file <file-name>      Sets a file to save the log to. If not
                                specified, no log will be saved.
 -m,--maps <arg>                A comma-separated list of map-id's that
                                should be rendered. Example:
                                'world,nether'
    --markers                   Updates the map-markers based on the map
                                configs
 -n,--mods <mods-folder>        Sets path of the folder containing the
                                mods that contain extra resources for
                                rendering.
 -r,--render                    Renders the maps configured in the
                                'render.conf' file
 -s,--generate-websettings      Updates the settings.json for the web-app
 -u,--watch                     Watches for file-changes after rendering
                                and updates the map
 -v,--mc-version <mc-version>   Sets the minecraft-version, used e.g. to
                                load resource-packs correctly. Defaults to
                                the latest compatible version.
 -V,--version                   Print the current BlueMap version
 -w,--webserver                 Starts the web-server, configured in the
                                'webserver.conf' file

Examples:

java -jar
./../../../../../../nix/store/gj75nw4gfcwndbxswzscz1i9011gcpnj-BlueMap-5.3
1-cli.jar -c './config/'
Generates the default/example configurations in a folder named 'config' if
they are not already present

java -jar
./../../../../../../nix/store/gj75nw4gfcwndbxswzscz1i9011gcpnj-BlueMap-5.3
1-cli.jar -r
Render the configured maps

java -jar
./../../../../../../nix/store/gj75nw4gfcwndbxswzscz1i9011gcpnj-BlueMap-5.3
1-cli.jar -w
Start only the webserver without doing anything else

java -jar
./../../../../../../nix/store/gj75nw4gfcwndbxswzscz1i9011gcpnj-BlueMap-5.3
1-cli.jar -ru
Render the configured maps and then keeps watching the world-files and
updates the map once something changed.
```
This PR sets an envvar to fix that, in addition to start using binary wrappers, since there was nothing that required the bash variant.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604087
base-commit: 19b2f3b9f8eb148975ba9fa4b59de83319632833
