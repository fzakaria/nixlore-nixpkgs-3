From: "alypeng" <alypeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailcatcher: Could not find daemons-1.3.1 in any of the sources (Bundler::GemNotFound)
Date: Sat, 25 Jul 2020 15:10:07 +0000
Message-ID: <85989.c663866102@nixpkgs.nixlore.dev>
In-Reply-To: <85989@nixpkgs.nixlore.dev>
References: <85989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85989#issuecomment-663866102
X-GitHub-Login: alypeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar issue and I found that my global bundler config was the problem.

```
# ~/.bundle/config

---
BUNDLE_PATH: "vendor/bundle"
```

#81442 changed the generated binstubs so that the `BUNDLE_PATH` environment variable is no longer set which I think means that bundler will now use `BUNDLE_PATH` from the global config if it exists.

```diff
diff --git a/pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb b/pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb
index add5db56d1d..1dfeaadf650 100644
--- a/pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb
+++ b/pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb
@@ -32,7 +32,7 @@ paths.each do |path|
 #

 ENV["BUNDLE_GEMFILE"] = #{gemfile.dump}
-ENV["BUNDLE_PATH"] = #{bundle_path.dump}
+ENV.delete 'BUNDLE_PATH'
 ENV['BUNDLE_FROZEN'] = '1'

 $LOAD_PATH.unshift #{bundler_path.dump} + "/lib"
```

This seems to result in bundler looking for gems in the wrong location.

A possible workaround is to set `BUNDLE_PATH` using an environment variable instead of using the global config since this value will be unset by the generated binstubs but will still have an effect when bundler is used from somewhere else.

There is also the `BUNDLE_IGNORE_CONFIG` environment variable which causes bundler to ignore all configuration but that might have other unwanted effects.
