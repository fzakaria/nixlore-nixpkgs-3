From: "CoderDayton" <CoderDayton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Fri, 04 Dec 2026 09:45:22 +0000
Message-ID: <595036.c7407772333@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#issuecomment-7407772333
X-GitHub-Login: CoderDayton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204094522.nwVJXB9FiAEBSnIW73Vt3KmPHVd5HBuNZmzJz0Gq8r0@z>

The libs in lib/mocktail are Nightcap's own Android stubs, not vendored, so they can't be swapped. The other binaries are internal helpers, no bin/ links needed. libexec works as LIBDIR. vulkan-headers can go, but keep vulkan-loader in buildInputs or it falls back to OpenGL.

Also, Nix builds couldn't update past the pinned Roblox version. That's fixed for the next release, which is coming soon, so it's probably worth bumping to that.
