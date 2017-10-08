From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Evolution_doesn=E2=80=99t_see_installed_Aspell_dictionaries?=
Date: Sun, 08 Oct 2017 14:36:18 +0000
Message-ID: <28815.c335010790@nixpkgs.nixlore.dev>
In-Reply-To: <28815@nixpkgs.nixlore.dev>
References: <28815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28815#issuecomment-335010790
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ASPELL_CONF` variable is used only by `aspell` binary and not by `libaspell` library.
I'm using this [patch](https://github.com/deedrah/overlays/blob/master/mypkgs/aspell/dict-dir-from-nix-profiles.patch) and something like this in `configuration.nix`
```
system.replaceRuntimeDependencies = with pkgs; [
    { original = aspell;
      replacement = aspell.overrideAttrs (oldAttrs: rec {
         patchPhase = oldAttrs.patchPhase + ''
         patch -p1 < ${./dict-dir-from-nix-profiles.patch}
       '';
      });
   }
];
```
It its similar to how is setup the `ASPELL_CONF` in Nix now, but works even for `libaspell`.

I cloud make pull request if anyone likes this.
