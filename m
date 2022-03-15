From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Tue, 15 Mar 2022 10:16:10 +0000
Message-ID: <24744.c1067800940@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-1067800940
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me restate the solution more clearly:

There are two packages that provide LLD in nixpkgs: `pkgs.lld` and `pkgs.llvmPackages.bintools`. The former is unwrapped, and doesn't, eg, set rpath. The latter is wrapped, and just works. So, the following fixed the issue I was having with compiling Rust code:

https://github.com/matklad/config/commit/440b1e2f80c952a7f319065638eafca600cec4d6
