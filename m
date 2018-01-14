From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Idris: fix "addEnvHooks: command not found" (#33820)
Date: Sun, 14 Jan 2018 02:08:44 +0000
Message-ID: <33838.c357483012@nixpkgs.nixlore.dev>
In-Reply-To: <33838@nixpkgs.nixlore.dev>
References: <33838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33838#issuecomment-357483012
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that. I'll eventually do a mass rebuild hosting up the definition so it's in scope of the prehook.

For now though, this workaround isn't quite right. Make the script a nativeBuildInput instead of a setup hook. The former will have it just affect the current build, as the preHook did, while the latter makes it *not* affect the current build and just downstream builds.
