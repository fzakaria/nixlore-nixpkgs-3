From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zword: init at 0.2.7
Date: Fri, 01 Jan 2027 19:33:14 +0000
Message-ID: <608227.c8289175313@nixpkgs.nixlore.dev>
In-Reply-To: <608227@nixpkgs.nixlore.dev>
References: <608227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608227#issuecomment-8289175313
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101193314.mP4D5igSDZZ6mzK0GAan1rviuA9NtWkqlhvOfWEzqLE@z>

Good point ! Upstream keeps `gui/` as a separate standalone Cargo workspace (with its own `gui/Cargo.lock`) and treats `zword-gui` as an **optional desktop client** so headless/CLI/MCP users don't pull in graphics dependencies (libGL, Wayland/X11, libxkbcommon, fontconfig, etc, etc...).

I have added `zword-gui` as a separate package in this PR. Going to push in a few minutes, when tests are finished. TY !
