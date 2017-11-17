From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: init at 0.9.0.2017-11-09
Date: Fri, 17 Nov 2017 02:02:28 +0000
Message-ID: <31626.c345123042@nixpkgs.nixlore.dev>
In-Reply-To: <31626@nixpkgs.nixlore.dev>
References: <31626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31626#issuecomment-345123042
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please review my changes.
- Upstream has declared version 0.9.0; we are using a more recent commit (and there is no reason not to)
- `dbus_libs` were deprecated in favor of `dbus`
- the `platforms` should be `linux` because it does not build on darwin and is not useful there
- I've added `gperftools` to enable tests
- `with rustPlatform` for `buildRustPackage` on the next line is just confusing, I'm going to update the example in the Nixpkgs manual
