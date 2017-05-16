From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit contains a forbidden reference to /tmp/nix-build-qtwebkit-5.6.2.drv-0
Date: Tue, 16 May 2017 10:21:57 +0000
Message-ID: <25585.c301739671@nixpkgs.nixlore.dev>
In-Reply-To: <25585@nixpkgs.nixlore.dev>
References: <25585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25585#issuecomment-301739671
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is security-related since any user can create `/tmp/nix-build-qtwebkit-5.8.0.drv-0` and cause other users of the same package to load `.so`:s from that path.

Now if we had https://github.com/NixOS/patchelf/commit/48143414941d91016efca2b0ef6f32475d6eaa75 in a patchelf release we could use that.
