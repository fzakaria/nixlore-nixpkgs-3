From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] gitlab: 11.10.4 -> 11.11.3
Date: Tue, 09 Jul 2019 23:02:11 +0000
Message-ID: <63056.c509841416@nixpkgs.nixlore.dev>
In-Reply-To: <63056@nixpkgs.nixlore.dev>
References: <63056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63056#issuecomment-509841416
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ar` command line looks just plain wrong:
```
ar  /nix/store/lyack7rns5h345aikzck59l9hsxfxdmn-ruby2.5.5-grpc-1.19.0/lib/ruby/gems/2.5.0/gems/grpc-1.19.0/src/ruby/ext/grpc/libs/opt/libz.a /nix/store/lyack7rns5h345aikzck59l9hsxfxdmn-ruby2.5.5-grpc-1.19.0/lib/ruby/gems/2.5.0/gems/grpc-1.19.0/src/ruby/ext/grpc/objs/opt/third_party/zlib/adler32.o  ...
```
It is missing a command character.

It looks to me like the grpc build system [expects](https://github.com/grpc/grpc/blob/9ed8734efb9b1b2cd892942c2c6dd57e903ce719/src/ruby/ext/grpc/extconf.rb) the `AR` environment variable to contain not just the path of the `ar` executable, but also the flags `rcs`.
