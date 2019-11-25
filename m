From: "ericnorris" <ericnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chef-dk is broken and missing some utils
Date: Mon, 25 Nov 2019 21:30:24 +0000
Message-ID: <70171.c558348729@nixpkgs.nixlore.dev>
In-Reply-To: <70171@nixpkgs.nixlore.dev>
References: <70171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70171#issuecomment-558348729
X-GitHub-Login: ericnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this; I tried to debug and build it myself locally but it never seemed to rebuild when I ran `nix-build -A chefdk -v` in my local copy of nixpkgs. Even so, `ls result/bin` showed just the `chef` binary and nothing else.

Eventually I tried the following diff to force a new build:

```diff
diff --git a/pkgs/development/tools/chefdk/default.nix b/pkgs/development/tools/chefdk/default.nix
index d5c74201418..102885866d6 100644
--- a/pkgs/development/tools/chefdk/default.nix
+++ b/pkgs/development/tools/chefdk/default.nix
@@ -1,7 +1,7 @@
 { lib, bundlerEnv, bundlerUpdateScript, ruby_2_4, perl, autoconf }:
 
 bundlerEnv {
-  pname = "chef-dk";
+  name = "chef-dk-2.4.17-1";
 
   ruby = ruby_2_4;
   gemdir = ./.;
```

Which caused `nix-build` to actually rebuild, and for some reason the rest of the binaries showed up in `result/bin` even with no other changes:

```
enorris:nixpkgs enorris$ ls result/bin/
berks				knife
bundle				ldiff
bundler				minitar
chef				mixlib-install
chef-apply			nokogiri
chef-client			ohai
chef-shell			pirb
chef-solo			pruby
chef-vault			pry
chef-zero			rackup
coderay				rake
cucumber-tag-expressions	rspec
erubis				rubocop
fauxhai				ruby-parse
ffi-yajl-bench			ruby-rewrite
foodcritic			rwinrm
gherkin-ruby			rwinrmcp
htmldiff			safe_yaml
httpclient			serverspec-init
inspec				thor
kitchen				tt
```

I'm relatively new to nix, so not sure why bumping the version changes anything.
