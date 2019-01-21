From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conan doesn't build since it was updated to 1.6.0
Date: Mon, 21 Jan 2019 09:42:44 +0000
Message-ID: <45395.c456009164@nixpkgs.nixlore.dev>
In-Reply-To: <45395@nixpkgs.nixlore.dev>
References: <45395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45395#issuecomment-456009164
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That aside, using Conan practically guarantees that you can't do a nix build, since that's done without network connectivity.

________________________________
From: arximboldi <notifications@github.com>
Sent: Monday, January 21, 2019 1:40 PM
To: NixOS/nixpkgs
Cc: Rohit Goswami; Comment
Subject: Re: [NixOS/nixpkgs] conan doesn't build since it was updated to 1.6.0 (#45395)

Yeah after trying to use Conan inside NixOS I am realising it is kinda hard since dependencies fetched through Conan often don't work because either a) if they are binaries, they have link time dependencies or b) when they are built from source they need patches to build inside Nixos (e.g. Qt).

—
You are receiving this because you commented.
Reply to this email directly, view it on GitHub, or mute the thread.
