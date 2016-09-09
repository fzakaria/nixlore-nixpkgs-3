From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get nokogiri, a rails dependency, to build with bundlerEnv
Date: Fri, 09 Sep 2016 23:56:32 +0000
Message-ID: <18401.c246071269@nixpkgs.nixlore.dev>
In-Reply-To: <18401@nixpkgs.nixlore.dev>
References: <18401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18401#issuecomment-246071269
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the important line from your logs:

```
/nix/store/s7skd7lkiaw1vnf5qjxkgy56r55plp1n-rubygems-2.4.8/lib/rubygems/dependency.rb:315:in `to_specs': Could not find 'pkg-config' (~> 1.1.7) among 5 total gem(s) (Gem::LoadError)
```

Nokogiri expects that the `pkg-config` gem is installed, which it then uses in its [`extconf.rb`](https://github.com/sparklemotion/nokogiri/blob/master/ext/nokogiri/extconf.rb) to invoke the `pkg-config` binary, in order to resolve CFLAGS and such during compilation of the native C extension.

Unfortunately, your `gemset.nix` appears to be broken: it doesn't show that `pkg-config` is a dependency of `nokogiri`, and therefore `bundlerEnv` doesn't know to pass along `pkg-config` when building `nokogiri`, which then results in the error message that I highlighted above.

Looks like there might be a bug in `bundix` that'll need to be fixed.

/cc @manveru
