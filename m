From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fallout fixes from #50293
Date: Wed, 14 Nov 2018 20:57:13 +0000
Message-ID: <50363.c438815581@nixpkgs.nixlore.dev>
In-Reply-To: <50363@nixpkgs.nixlore.dev>
References: <50363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50363#issuecomment-438815581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50363&attempt_id=7fdaa777-f6d3-4da6-8cb5-ab751fe9ec67)

Attempted: dxx-rebirth, glib, mapnik, xboxdrv

Partial log (click to expand)
```
In file included from similar/main/render.cpp:33:0:
common/main/render_state.h: In function 'void d2x::render_mine(d2x::vcsegidx_t, dcx::fix, d2x::window_rendered_data&)':
common/main/render_state.h:20:9: error: '<anonymous>.render_state_t::per_segment_state_t::render_window' may be used uninitialized in this function [-Werror=maybe-uninitialized]
  struct per_segment_state_t
         ^~~~~~~~~~~~~~~~~~~
cc1plus: some warnings being treated as errors
scons: *** [similar/main/.d2x-rebirth.render.o] Error 1
scons: building terminated because of errors.
builder for '/nix/store/cdwiwx7g7iw0ybzv655g6y2cgqzcgvms-dxx-rebirth-0.59.100.drv' failed with exit code 2
error: build of '/nix/store/cdwiwx7g7iw0ybzv655g6y2cgqzcgvms-dxx-rebirth-0.59.100.drv', '/nix/store/yk582m4kj69kgyk5g7b0yw410g1z66z0-mapnik-3.0.21.drv' failed
```
