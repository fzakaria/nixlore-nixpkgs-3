From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fixing pulseaudio access
Date: Sun, 19 Apr 2020 11:55:48 +0000
Message-ID: <85451.c616115321@nixpkgs.nixlore.dev>
In-Reply-To: <85451@nixpkgs.nixlore.dev>
References: <85451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85451#issuecomment-616115321
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I may have found a solution that doesn’t involve changing `LD_LIBRARY_PATH`. 

The `*.node` files in the package seem to be some kind of dynamic libraries loaded by Electron/Node and it seems that one of them (`slimcore.node` I suspect) is attempting to load pulseaudio dynamically. It seems that the RPATH from the main application binary is not taken into account when the module is attempting to dynamically load(?) pulseaudio.

Adding `runtimeDependencies` to the RPATH of the Node modules seems to fix the issue.

@Elyhaka can you test removing the `makeWrapper` bits and adding these? At least for me it changes the client to “Skype” in pavucontrol, like you [described](https://github.com/NixOS/nixpkgs/issues/85449#issuecomment-615365620).

```nix
  dontAutoPatchelf = true;

  # Include runtimeDependencies in the RPATH of the included Node modules
  # so that dynamic loading works. See: https://github.com/NixOS/nixpkgs/issues/85449
  postFixup = ''
    autoPatchelf "$out"

    runtime_rpath="${lib.makeLibraryPath runtimeDependencies}"

    for mod in $(find "$out/opt/teams" -name '*.node'); do
      mod_rpath="$(patchelf --print-rpath "$mod")"

      echo "Adding runtime dependencies to RPATH of Node module $mod"
      patchelf --set-rpath "$runtime_rpath:$mod_rpath" "$mod"
    done;
  '';
```
