From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Tue, 10 Apr 2018 15:57:05 +0000
Message-ID: <38639.c380153414@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-380153414
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg 

@periklis's full quote is
> - `allowBroken` to true to get linux-pinned packages built on other platforms, e.g. try to fix those and enable `unix`

The idea is that *if* there's a package that should work on more than linux, first change it from `meta.platforms = linux` to `meta.platforms = unix` and `allowBroken = !stdenv.hostPlatform.isLinux`, and then use `config.allowBroken = true;`. `config.allowUnsupportedPlatform` shouldn't really be need to be used, and will indeed mess things up things like enabled optional `libseccomp` dependencies.
