From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set operations on meta.platforms
Date: Tue, 18 Dec 2018 20:07:58 +0000
Message-ID: <52463.c448352871@nixpkgs.nixlore.dev>
In-Reply-To: <52463@nixpkgs.nixlore.dev>
References: <52463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52463#issuecomment-448352871
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry, I didn't consider that `platforms` no longer is a simple set of strings ... obviously there won't be overlap between `unix` and `i686` because they represent different aspects of a platform. `lib.systems.doubles.unix` and `lib.systems.doubles.i686` are more like what I had in mind, as in

```
nix-repl> lib.subtractLists lib.systems.doubles.i686 lib.systems.doubles.unix
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7l-linux" "mipsel-linux" "x86_64-cygwin" "x86_64-darwin" "x86_64-freebsd" "x86_64-linux" "x86_64-netbsd" "x86_64-openbsd" "x86_64-solaris" ]
```
