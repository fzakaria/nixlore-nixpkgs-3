From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nicotine-plus: 1.4.1 -> unstable-2020-05-24
Date: Mon, 18 May 2020 20:44:39 +0000
Message-ID: <86683.c630425558@nixpkgs.nixlore.dev>
In-Reply-To: <86683@nixpkgs.nixlore.dev>
References: <86683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86683#issuecomment-630425558
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplified with `strictDeps = false` at the suggestion of @jtojnar.

@Ericson2314 I guess with gobject-introspection, Python, and `checkPhase` this is already a mess for cross-compilation, but disabling `strictDeps` makes me a little anxious; is there a better way to get setup hooks running for `(install)CheckPhase`? [Previously](https://github.com/NixOS/nixpkgs/commit/6bdf21564e74691a5e679f668f63f31f46375c58#diff-18f751e415743dd11cf6c52ba69c34ffR56-R83) none of the setup hooks for `gdk-pixbuf` and similar were running.
