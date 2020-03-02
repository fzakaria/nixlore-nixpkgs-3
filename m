From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundler: 1.17.3 -> 2.1.4
Date: Mon, 02 Mar 2020 15:22:21 +0000
Message-ID: <81442.c593455807@nixpkgs.nixlore.dev>
In-Reply-To: <81442@nixpkgs.nixlore.dev>
References: <81442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81442#issuecomment-593455807
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru did you have any success using the bundlerEnv, etc, with this change? As I understand it, nix's ruby infrastructure doesn't yet handle bundler 2. Hopefully the changes required are minimal.

The first thing I've found is that bundler seems to append a [`ruby_scope`][] to the value of `path` (set via `BUNDLER_PATH`), that includes the ruby engine and version. Poking around with strace seems to confirm this, note the `lib/ruby/gems/2.7.0/ruby/2.7.0`:

```
$ strace bundle ls
stat("/nix/store/lm0f2scqkwnpzzkkyr0a8rz5yi0pgssq-redactd-env/lib/ruby/gems/2.7.0/ruby/2.7.0", 0x7ffe054cc3d0) = -1 ENOENT (No such file or directory)
```

It [doesn't add the suffix][] when `path.system` is `true`, but according to the [`validator spec`][], this is not supported when using `path`.

I applied this horrible hack to see if there were further problems, and so far things appear to be working.

```diff
diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
index 0812ff590a5..c7b021bee67 100644
--- a/pkgs/development/ruby-modules/bundled-common/default.nix
+++ b/pkgs/development/ruby-modules/bundled-common/default.nix
@@ -107,7 +107,10 @@ let
     postBuild = genStubsScript (defs // args // {
       inherit confFiles bundler groups;
       binPaths = envPaths;
-    }) + lib.optionalString (postBuild != null) postBuild;
+    }) + lib.optionalString (postBuild != null) postBuild + ''
+      mkdir $out/${ruby.gemPath}/${ruby.rubyEngine}
+      ln -s .. $out/${ruby.gemPath}/${ruby.rubyEngine}/${ruby.version.libDir}
+    '';

     meta = { platforms = ruby.meta.platforms; } // meta;
```

I'd really like to spend some time to look at this properly, but I find my hands full at the moment. Thank you for working on this.

[`ruby_scope`]: https://github.com/rubygems/bundler/blob/788a4071cf4e0b42f83e25ba2aedaf0b63546866/lib/bundler.rb#L216
[doesn't add the suffix]: https://github.com/rubygems/bundler/blob/788a4071cf4e0b42f83e25ba2aedaf0b63546866/lib/bundler/settings.rb#L222
[`validator spec`]: https://github.com/rubygems/bundler/blob/788a4071cf4e0b42f83e25ba2aedaf0b63546866/spec/bundler/settings/validator_spec.rb#L16
