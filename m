From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: Don't use envHooks anymore
Date: Sat, 06 Jan 2018 22:38:40 +0000
Message-ID: <33524.c355783312@nixpkgs.nixlore.dev>
In-Reply-To: <33524@nixpkgs.nixlore.dev>
References: <33524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33524#issuecomment-355783312
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `env<Foo><Bar>Hooks` gets applied to `pkgs<Foo><Bar>` only. On native it doesn't matter, for back compat, but let's not count on that!

`addEnvHooks <Foo-offset>` adds to each `env<Foo>*Hooks`, cause normally you don't care about the target platform of the dependency being mapped.

Basically, gettext is always a native build input, so use host offset for other native build inputs, or target offset for build inputs.
