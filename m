From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix loading of library
Date: Tue, 03 Dec 2019 15:38:11 +0000
Message-ID: <74874.r326235285@nixpkgs.nixlore.dev>
In-Reply-To: <74874@nixpkgs.nixlore.dev>
References: <74874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74874#pullrequestreview-326235285
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

One of the reasons we prefer patches to environment variables is that env vars get inherited by child programs. This is especially bad with terminal emulator, which will be running other programs. `LD_LIBRARY_PATH` will take precedence over their `DT_RUNPATH` entries, which Nix heavily relies on.
