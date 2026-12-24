From: "Sander-Mirck" <Sander-Mirck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimmory: put kepubify and ffprobe on PATH
Date: Thu, 24 Dec 2026 11:16:10 +0000
Message-ID: <606093.c8031037196@nixpkgs.nixlore.dev>
In-Reply-To: <606093@nixpkgs.nixlore.dev>
References: <606093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606093#issuecomment-8031037196
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! Updated as suggested:

- Moved `kepubify` and `ffmpeg-headless` from the package wrapper/`buildInputs` to `systemd.services.grimmory.path` in the NixOS module.
- Removed the now-unnecessary wrapper `PATH` and the runtime-only tools from `buildInputs`, so changes to either package no longer trigger a `grimmory` rebuild.
- Updated `nixosTests.grimmory` to check the generated service unit, and re-ran `nix build .#grimmory .#nixosTests.grimmory` — all subtests pass.
