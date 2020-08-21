From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfhack: 0.47.04-alpha0 -> 0.47.04-r1
Date: Fri, 21 Aug 2020 20:16:15 +0000
Message-ID: <88497.c678473969@nixpkgs.nixlore.dev>
In-Reply-To: <88497@nixpkgs.nixlore.dev>
References: <88497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88497#issuecomment-678473969
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.47.04-r2 is out, but includes a problematic change to path handling in this commit: https://github.com/DFHack/dfhack/commit/56e43a0dde023c5a4595a22b29d800153b31e3c4. This causes many errors like `tweak is not a recognized command.` to be printed (because the path it finds is the stock dwarf-fortress path, not `~/.local/share/df_linux` with all its relied-upon dfhack goodies).

~~I don't know how we should fix this. It likely requires some special trickery on our part due to the split between dwarf-fortress itself and dfhack. Locally, however, I've just reverted that commit (and added the revert the patches list) for dfhack. This appears to work fine.~~ See below diff. There might be better solutions, but this one works as well.

EDIT: This is a shorter solution that doesn't necessitate a revert patch. Since we already have `DF_DIR` set, we can just export it and rely on that path.

```diff
diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index bd37f6180b1..a0baa6d6336 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -109,6 +109,11 @@ let
     };
 
     patches = [ ./fix-stonesense.patch ];
+
+    postPatch = ''
+      sed -i 's@cached_path = path_string.*@cached_path = getenv("DF_DIR");@' library/Process-linux.cpp
+    '';
+
     nativeBuildInputs = [ cmake perl XMLLibXML XMLLibXSLT fakegit ];
     # We don't use system libraries because dfhack needs old C++ ABI.
     buildInputs = [ zlib SDL ]
diff --git a/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in b/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in
index 054935af012..b041067d89e 100644
--- a/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in
+++ b/pkgs/games/dwarf-fortress/wrapper/dwarf-fortress-init.in
@@ -1,6 +1,6 @@
 shopt -s extglob
 
-[ -z "$DF_DIR" ] && DF_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/df_linux"
+[ -z "$DF_DIR" ] && export DF_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/df_linux"
 env_dir="@env@"
 exe="$env_dir/@exe@"
```
