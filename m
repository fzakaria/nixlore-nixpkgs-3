From: "drzln" <drzln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundix does not work: "Could not find 'bundler'"
Date: Fri, 22 Apr 2022 21:07:05 +0000
Message-ID: <68089.c1106863822@nixpkgs.nixlore.dev>
In-Reply-To: <68089@nixpkgs.nixlore.dev>
References: <68089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68089#issuecomment-1106863822
X-GitHub-Login: drzln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am hitting this. My local bundler is and should be 1.17.3
```
[luis@rio:~/code/tapresearch/raynor]$ bundler --version
Bundler version 1.17.3

[luis@rio:~/code/tapresearch/raynor]$
```
however bundix complains it cannot find it
```
Traceback (most recent call last):
        8: from /nix/store/95z7ajqpq9wld4i0x11qijjrs2q8hak6-bundix-2.5.1/bin/.bundix-wrapped:18:in `<main>'
        7: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems.rb:298:in `activate_bin_path'
        6: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems.rb:298:in `synchronize'
        5: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems.rb:299:in `block in activate_bin_path'
        4: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems/specification.rb:1372:in `activate'
        3: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems/specification.rb:1390:in `activate_dependencies'
        2: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems/specification.rb:1390:in `each'
        1: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems/specification.rb:1402:in `block in activate_dependencies'
/nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems/dependency.rb:313:in `to_specs': Could not find 'bundler' (1.17.3) required by your /home/luis/code/tapresearch/raynor/Gemfile.lock. (Gem::MissingSpecVersionError)
To update to the latest version installed on your system, run `bundle update --bundler`.
To install the missing version, run `gem install bundler:1.17.3`
Checked in 'GEM_PATH=/nix/store/mz69s3mfhjmakvcf7438rg14pa2vfm8q-bundler-2.3.9/lib/ruby/gems/2.7.0:/nix/store/95z7ajqpq9wld4i0x11qijjrs2q8hak6-bundix-2.5.1/lib/ruby/gems/2.7.0:lib/ruby/gems/2.7.0' , execute `gem env` for more information
        8: from /nix/store/95z7ajqpq9wld4i0x11qijjrs2q8hak6-bundix-2.5.1/bin/.bundix-wrapped:18:in `<main>'
        7: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems.rb:298:in `activate_bin_path'
        6: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems.rb:298:in `synchronize'
        5: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems.rb:299:in `block in activate_bin_path'
        4: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems/specification.rb:1372:in `activate'
        3: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems/specification.rb:1390:in `activate_dependencies'
        2: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems/specification.rb:1390:in `each'
        1: from /nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems/specification.rb:1401:in `block in activate_dependencies'
/nix/store/7hc78l1iq9ibjc59qyfzb2fm2pi04m1h-ruby-2.7.6/lib/ruby/2.7.0/rubygems/specification.rb:1404:in `rescue in block in activate_dependencies': Could not find 'bundler' (>= 1.11) among 51 total gem(s) (Gem::MissingSpecError)
Checked in 'GEM_PATH=/nix/store/mz69s3mfhjmakvcf7438rg14pa2vfm8q-bundler-2.3.9/lib/ruby/gems/2.7.0:/nix/store/95z7ajqpq9wld4i0x11qijjrs2q8hak6-bundix-2.5.1/lib/ruby/gems/2.7.0:lib/ruby/gems/2.7.0' at: /nix/store/95z7ajqpq9wld4i0x11qijjrs2q8hak6-bundix-2.5.1/lib/ruby/gems/2.7.0/specifications/bundix-2.5.0.gemspec, execute `gem env` for more information
```
Current packaging that causes this is...
```
{ stdenv, bundlerEnv, buildRubyGem, pkgs, lib, }:
with pkgs;
let

  # a ruby interpreter for building other things
  # bundler 1.17.3
  # minitest 5.10.1
  build_ruby = stdenv.mkDerivation {
    buildInputs = [ zlib openssl ];
    name = "ruby-2.4";
    gemPath = "./.gem";
    meta = { platforms = [ "x86_64-linux" ]; };
    src = fetchurl {
      url = "https://cache.ruby-lang.org/pub/ruby/2.4/ruby-2.4.4.tar.gz";
      sha256 = "sha256-JU8cGnnkzIFNHnMgvFvdmV3FfghyfTCnZ2ZGGanIrlo=";
    };
  };

  this_bundler = buildRubyGem
    rec {
      ruby = build_ruby;
      name = "${gemName}-${version}";
      gemName = "bundler";
      version = "1.17.3";
      source.sha256 = "sha256-vEv3W1SLJ0UaqfRDsYxGpzndIq1596X5C0hTdqZ9w1I=";
      dontPatchShebangs = true;
      postFixup = ''                                                        
        sed -i -e "s/activate_bin_path/bin_path/g" $out/bin/bundle          
    '';
    };


  ruby_simple = stdenv.mkDerivation {
    buildInputs = [ zlib this_bundler ];
    name = "ruby-2.4";
    gemPath = "./.";
    meta = { platforms = [ "x86_64-linux" ]; };
    src = fetchurl {
      url = "https://cache.ruby-lang.org/pub/ruby/2.4/ruby-2.4.4.tar.gz";
      sha256 = "sha256-JU8cGnnkzIFNHnMgvFvdmV3FfghyfTCnZ2ZGGanIrlo=";
    };
  };

  # there is a script in the raynor repository called
  # ./bin/bundler this should have priority over in the
  # path.  We should not remove ./bin/bundler since it
  # might be used and I don't think nix configs
  # should need to effect anything in a repository
  # so it is reasonable to create a shell script and pass
  # it to the bundler in the derivation.
  bundle_script = pkgs.writeShellScriptBin "bundler" ''
    ${this_bundler}/bin/bundler $@
  '';

  # ruby = ruby_2_4.overrideAttrs (attrs: rec {
  #   patches = [];
  #   # phases = ["installPhase"];
  #   # pname = "ruby";
  #   # version = "2.4.4";
  #   # NROFF = "";
  #   # outputs = ["out"];
  #   # nativeBuildInputs = [];
  #   # buildInputs = [];
  #   # enableParallelBuilding = true;
  #   # patches = [];
  #   # installFlags = "";
  #   # # installPhase = ''
  #   # #   mkdir -p $out
  #   # #   autoconf -f
  #   # #   ./configure --prefix=$out
  #   # #   make clean
  #   # #   make
  #   # #   make install
  #   # #   make clean
  #   # # '';
  #   # src = fetchurl {
  #   #   url = "https://cache.ruby-lang.org/pub/ruby/2.4/ruby-2.4.4.tar.gz";
  #   #   sha256 = "sha256-JU8cGnnkzIFNHnMgvFvdmV3FfghyfTCnZ2ZGGanIrlo=";
  #   # };
  # });
  minitest = buildRubyGem {
    inherit ruby;
    gemName = "minitest";
    type = "gem";
    version = "5.10.1";
    source.sha256 = "1yk2m8sp0p5m1niawa3ncg157a4i0594cg7z91rzjxv963rzrwab";
    gemPath = [ ];
  };
  this_bundix = bundix.overrideAttrs (attrs: rec {
    buildInputs = [ this_bundler build_ruby minitest rake nix-prefetch-scripts ];
  });

  gems = bundlerEnv {
    name = "rubyproject";
    gemdir = ./.;
    ruby = ruby_simple;
    # gemConfig = pkgs.defaultGemConfig // {
    #   nokogiri = attrs: {
    #     buildFlags = [
    #       "--use-system-libraries"
    #       "--with-zlib-lib=${zlib.out}/lib"
    #       "--with-zlib-include=${zlib.dev}/include"
    #       "--with-xml2-lib=${libxml2.out}/lib"
    #       "--with-xml2-include=${libxml2.dev}/include/libxml2"
    #       "--with-xslt-lib=${libxslt.out}/lib"
    #       "--with-xslt-include=${libxslt.dev}/include"
    #       "--with-exslt-lib=${libxslt.out}/lib"
    #       "--with-exslt-include=${libxslt.dev}/include"
    #       "--with-iconv-dir=${libiconv}"
    #       "--with-opt-include=${libiconv}/include"
    #     ];
    #     BuildInputs = with pkgs; [
    #
    #       libxslt
    #       libxslt.dev
    #
    #       libxml2
    #       libxml2.dev
    #
    #       zlib
    #       zlib.dev
    #
    #       libiconv
    #     ];
    #   };
    # };
  };
in
stdenv.mkDerivation {
  name = "rubyproject";
  src = ./.;
  # this way we can get nokogiri
  # buildInputs = [ gems.wrappedRuby gems ruby ];
  buildInputs = [ gems.wrappedRuby gems this_bundler bundle_script this_bundix ];
  # dontUnpack = true;
  shellHook = ''
    # prioritize ${this_bundler} being called over ./bin/bundler
    PATH=${this_bundler}/bin:$PATH
  '';
  installPhase = ''
    cp -r $src $out
  '';
}
```
it attempts to use a derivation of bundler-2.3.9 when I would like it to target the bundler-1.17.3 that exists.
