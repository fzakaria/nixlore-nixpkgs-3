From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gdb: configure with stdenv.cc.cc.lib safe path
Date: Sun, 01 Dec 2019 01:32:46 +0000
Message-ID: <73574.c560037013@nixpkgs.nixlore.dev>
In-Reply-To: <73574@nixpkgs.nixlore.dev>
References: <73574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73574#issuecomment-560037013
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 It is, but each stage has it's own (potentially different) `stdenv.cc.cc.lib`. Tools are gotten from `buildPackages`, and so we have `buildPackages.targetPackages.stdenv.cc.cc.lib` and so the `buildPackages.targetPackages` cancels out and we get back to `stdenv.cc.cc.lib`.
