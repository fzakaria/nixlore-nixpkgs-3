From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ModuleBuild (a dependency of git) fails to cross-compile
Date: Tue, 15 Feb 2022 14:21:46 +0000
Message-ID: <66741.c1040331470@nixpkgs.nixlore.dev>
In-Reply-To: <66741@nixpkgs.nixlore.dev>
References: <66741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66741#issuecomment-1040331470
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempted to do a quick fix by looking more closely at modules pulled in by `Array::Compare` and it's dependencies, but it quickly becomes a rabbit hole where `Module::Build` or a dynamic perl (in case of tests for Type::Tiny) is needed. Need figure out how to fix Module::Build for cross builds to solve this class of recurring problems ...

Anyway, I've added a workaround for stc that avoids Array::Compare here #160176
