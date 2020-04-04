From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundler: 1.17.3 -> 2.1.4
Date: Sat, 04 Apr 2020 04:37:24 +0000
Message-ID: <81442.c608972452@nixpkgs.nixlore.dev>
In-Reply-To: <81442@nixpkgs.nixlore.dev>
References: <81442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81442#issuecomment-608972452
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru you’re missing a source of gems in the bin stub generator, which is breaking asciidoctor which is required for the test-vm closure. In my PR I set `GEM_HOME` and `GEM_PATH` to match the shell script wrappers. These two lines: https://github.com/NixOS/nixpkgs/blob/75473a412ba1263f9625c87367e8734931f2c8a5/pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb#L37-L38

This is enough to start the test vm, but redmine itself fails due to requiring bundler 1.x. This is probably the [auto switch][] feature added in bundler2. Changing the bundler version in the lock file like so:

```diff
diff --git a/pkgs/applications/version-management/redmine/Gemfile.lock b/pkgs/applications/version-management/redmine/Gemfile.lock
index 806847a298e..66326b28235 100644
--- a/pkgs/applications/version-management/redmine/Gemfile.lock
+++ b/pkgs/applications/version-management/redmine/Gemfile.lock
@@ -225,4 +225,4 @@ DEPENDENCIES
   yard

 BUNDLED WITH
-   1.16.3
+   2.1.4
```

And now the redmine tests pass.

It seems like we have two options:
 - update all the Gemfile.lock files in tree
 - provide both bundler gems

The first is less complex but is harsher on out of tree consumers which still specify bundler 1.x in their gemfiles. The second is an easier upgrade path, but getting away from bundler 1’s mysterious breakage is what started this. 

[auto switch]: https://bundler.io/guides/bundler_2_upgrade.html#version-autoswitch
