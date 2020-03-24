From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 17:14:47 +0000
Message-ID: <83234.c603380610@nixpkgs.nixlore.dev>
In-Reply-To: <83234@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#issuecomment-603380610
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`quartus_help` was disabled because it requires another download, so I felt it should be optional and I hadn't gone through the trouble of setting it up, no more reason than that.

The logo is a nice find, I'll include that. The ModelSim executables look reasonable, I will add them. However, I don't like having multiple loops with redundant elements. In this case, there is a bug here from copy/paste, specifically:

```
+    for executable in ${lib.concatStringsSep " " (modelsimExecutables)}; do
+        echo wrapping ${quartus}/modelsim_ase/bin/$executable
+        echo "#!${stdenv.shell}" >> $out/bin/$executable
+        echo "$WRAPPER ${quartus}/quartus/sopc_builder/bin/$executable \$@" >> $out/bin/$executable
+        chmod +x $out/bin/$executable
+    done
```
should be `${quartus}/modelsim_ase` instead of `${quartus}/quartus/sopc_builder`.

in my original version I had two copies of each executable, with the following reasoning:
- the original paths (`$out/quartus/bin/*`, $out/quartus/sopc_builder/bin/*`, $out/modelsim_ase/bin/*`) in case people had scripted against a standard quartus install dir
- links in `$out/bin/*` for a better user experience with `nix run`.

so I think it's useful to keep both.

Is the `-a $1` in `exec $@` necessary? Since the first item of `$@` is passed as the command name anyway? In the change you proposed to `buildFHSUserEnv` it makes sense (since it's `-a $0`) but for `-a $1` I think it's redundant.
