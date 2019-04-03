From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross-build
Date: Wed, 03 Apr 2019 21:32:14 +0000
Message-ID: <51842.c479666885@nixpkgs.nixlore.dev>
In-Reply-To: <51842@nixpkgs.nixlore.dev>
References: <51842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51842#issuecomment-479666885
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried a build without `--destdir $GEM_HOME` and the native build's file listing is not identical to the previously working one.

```diff
diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index e7aedfc0750..4d1775db8c7 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -146,7 +146,7 @@ let
         postInstall = ''
           # Update rubygems
           pushd rubygems
-          ${buildRuby} setup.rb --destdir $GEM_HOME
+          ${buildRuby} setup.rb
           popd

           # Remove unnecessary groff reference from runtime closure, since it's big
```

@immae if you're interested in trying.

~~Waiting on a cross aarch64 build to see. how it reacts.~~

~~Though,~~ Quoting @Mic92 

> Without --destdir it tries to install gemspec files in buildRuby.

It is an issue, it won't build without `--destdir`; though confirming that a cross-built ruby will have the same deeply nested paths.

* * *

Here's where I'm at: making `--destdir` conditional to cross-compilation is not the way to go, since it would (AFAIUI) cause the same gemdir breakage, but only when cross-compiling. Played around with `GEM_HOME` and `--destdir` and it really looks like there's a bad interaction with setting both of them.
