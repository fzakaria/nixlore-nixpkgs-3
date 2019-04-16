From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Tue, 16 Apr 2019 19:23:38 +0000
Message-ID: <59344.c483809701@nixpkgs.nixlore.dev>
In-Reply-To: <59344@nixpkgs.nixlore.dev>
References: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344#issuecomment-483809701
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some quick additional notes before I forget, though I don't have much time to elaborate right now:

- Mods for games are also plugins, not sure whether those require special handling.
- There's currently a disconnect in cases where plugins can be managed from within the application as well as from Nix configuration; there should probably be some sort of way to reconcile that, though it may involve extra tooling.
- PlatformIO orchestrates a bunch of different tools for interacting with different embedded devices and architectures; it currently downloads those on runtime. Not sure if that would fall under the conceptual meaning of 'plugins' here.
