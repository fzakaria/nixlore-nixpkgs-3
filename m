From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove cross suffix from envHook
Date: Wed, 21 Nov 2018 20:09:13 +0000
Message-ID: <50881.c440794465@nixpkgs.nixlore.dev>
In-Reply-To: <50881@nixpkgs.nixlore.dev>
References: <50881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50881#issuecomment-440794465
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are less clear than the FAQ, but actually exhaustive.
- If it is used at build-time it's `depsBuildXXX`
- If it is used at run-time it's `depsHostXXX`. [Stack linking doesn't effect this, even if it allows us to forget where things came from.]
- If it is a tool and "acts" (e.g. helps build) on build-time stuff, then it's `depsXXXBuild`
- If it is a tool and "acts" on run-time stuff, then it's `depsXXXHost`
- if it is not a tool, it's `depsXXX(XXX+1)` (build + 1 == host, host +1 == target)
- for backwards compatibility, use `nativeBuildInputs` instead of `depsBuildHost` and `buildInputs` instead of `depsHostTarget`.

This is in fact what the cross complication section of the manual says, in longer terms that no one wants to read. I have no problem with the convenience FAQ, but in the odd cases people have to full back on the full principles. `strictDeps` will help by forcing people to do the right thing in the native case so if they blindly debug, it comes out correctly.
