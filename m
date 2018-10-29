From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Disallow references to nativeBuildInputs
Date: Mon, 29 Oct 2018 19:27:43 +0000
Message-ID: <49417.c434046928@nixpkgs.nixlore.dev>
In-Reply-To: <49417@nixpkgs.nixlore.dev>
References: <49417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49417#issuecomment-434046928
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wooo! Long wanted to do this; it's a huge benefit to native users on this. The one thing is actually I think we need to do `allowedReferences` on the other deps, rather than `disallowedReferences` on those deps, because of the case where something is a both a build-time and run-time dep in the native build.

The other issue was that `dev` inputs sometimes do depend on build time, as @vcunat and @dezgeg. But I'd love to see how bad the damage is empirically, first. For example if fix patchShebangs (again!) first so bash shebanges would say unpatched (or use `/usr/bin/env`) rather than be the `stdenv.shell` `defaultNativeBuildInput`, we'd avoid that problem.
