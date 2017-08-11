From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ruby built
Date: Fri, 11 Aug 2017 17:25:16 +0000
Message-ID: <28083.rc132740875@nixpkgs.nixlore.dev>
In-Reply-To: <28083.patch.79371eb5ce08@nixpkgs.nixlore.dev>
References: <28083@nixpkgs.nixlore.dev> <28083.patch.79371eb5ce08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28083#discussion_r132740875
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -49,12 +49,12 @@ let
>            rev    = tag;
>            sha256 = sha256.git;
>          } else fetchurl {
> -          url = "http://cache.ruby-lang.org/pub/ruby/${ver.majMin}/ruby-${ver}.tar.gz";

Actually this works for me, if you take a look at `ruby-version.nix`, you see  `__toString`.
If I add:

```
url = lib.traceVal "http://cache.ruby-lang.org/pub/ruby/${ver.majMin}/ruby-${ver}.tar.gz";
```

I see:

```
trace: http://cache.ruby-lang.org/pub/ruby/2.3/ruby-2.3.4.tar.gz
```

Could this error happen when using an old version of nix?

cc: @zimbatm
