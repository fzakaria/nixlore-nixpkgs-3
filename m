From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw-tes3mp: fix build
Date: Thu, 23 Jan 2020 01:28:34 +0000
Message-ID: <78312.c577464050@nixpkgs.nixlore.dev>
In-Reply-To: <78312@nixpkgs.nixlore.dev>
References: <78312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78312#issuecomment-577464050
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse
> are thegcc 9 bugs being tracked upstream? Are there many?

There are are errors:
/build/source/./apps/openmw-mp/Script/ScriptFunctions.hpp:153:5: error: 'constexpr ScriptFunctionPointer::ScriptFunctionPointer(Function<R, Types ...>) [with R = void; Types = {bool}; Function<R, Types ...> = void (*)(bool)]' called in a constant expression

They are not reported as I don't know the language. Maybe project author will do something.

> PS. new openscenegraph will be out soon but minor release so shouldn't be impacting. I might ping you in #77799 for testing, if you don't mind.

Not necessary. @abbradar overrides `osc` source point in openmw derivation https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/openmw/default.nix#L5 and I just reuse openmw package.
