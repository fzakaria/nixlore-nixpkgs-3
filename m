From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Tue, 28 Jul 2020 01:50:02 +0000
Message-ID: <88110.r456247430@nixpkgs.nixlore.dev>
In-Reply-To: <88110@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#pullrequestreview-456247430
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In addition to this not really working in its current state, I made these changes to fix some argument and escaping issues:
```diff
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 67f20732082..fe3220c8b37 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -74,7 +74,7 @@ let
   };
   ## Here we calculate all of the arguments to `makeWrapper`
   # We start with the exectutable itself
-  makeWrapperArgs = [ "${neovim}/bin/nvim" "$out/bin/nvim" "--argv0" "'$0'" ]
+  makeWrapperArgs = [ "${neovim}/bin/nvim" "${placeholder "out"}/bin/nvim" "--argv0" "$0" ]
     # For every "host" program neovim supports, we map according to the attrset
     # `hostprog_check_table` what flags to add to wrapper
     ++ (lib.lists.flatten (lib.attrsets.mapAttrsToList (
@@ -82,28 +82,28 @@ let
       withProg:
       [ "--add-flags"
         # --cmd is needed even if we disable this ${prog} provider or not
-        ("\"--cmd " +
+        (lib.escapeShellArgs [ "--cmd"
           (if withProg then
             # All host programs end up in the same path
-            "'let g:${prog}_host_prog=$out/bin/nvim-${prog}'"
+            "let g:${prog}_host_prog='${placeholder "out"}/bin/nvim-${prog}'"
           else
             # Tells nvim to practically not load this provider
-            "'let g:loaded_${prog}_provider=1'"
+            "let g:loaded_${prog}_provider=1"
           )
-        + "\"")
+        ])
       ]
     ) hostprog_check_table))
     ++ lib.optionals withRuby [
       "--set" "GEM_HOME" "${rubyEnv}/${rubyEnv.ruby.gemPath}"
     ]
     ++ lib.optionals (binPath != "") [
-      "--suffix" "PATH" binPath
+      "--suffix" "PATH" ":" binPath
     ]
     # this relies on a patched neovim, see
     # https://github.com/neovim/neovim/issues/9413
     ++ lib.optionals (configure != {}) [
-      "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "$out/rplugin.vim"
-      "--add-flags" "-u" "${vimUtils.vimrcFile configure}"
+      "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "${placeholder "out"}/rplugin.vim"
+      "--add-flags" "-u ${vimUtils.vimrcFile configure}"
     ]
   ;
 
@@ -114,7 +114,7 @@ let
         # Remove the symlinks created by symlinkJoin which we need to perform
         # extra actions upon
         rm $out/share/applications/nvim.desktop $out/bin/nvim
-        makeWrapper ${builtins.concatStringsSep " " makeWrapperArgs} ${extraMakeWrapperArgs}
+        makeWrapper ${lib.escapeShellArgs makeWrapperArgs} ${extraMakeWrapperArgs}
         substitute ${neovim}/share/applications/nvim.desktop $out/share/applications/nvim.desktop \
           --replace 'TryExec=nvim' "TryExec=$out/bin/nvim" \
           --replace 'Name=Neovim' 'Name=WrappedNeovim'
```
