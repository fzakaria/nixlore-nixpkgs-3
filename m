From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "meson: 0.46.1 -> 0.47.0"
Date: Mon, 13 Aug 2018 20:03:14 +0000
Message-ID: <44040.c412645128@nixpkgs.nixlore.dev>
In-Reply-To: <44040@nixpkgs.nixlore.dev>
References: <44040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44040#issuecomment-412645128
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All NixOS test VMs, blocked things for quite some time and was a beast to track down.  See description at top, the breakage is subtle (although corruption of binarirs is not small issue!!) as things appear to work at first.

I'll check later (soon as I can) but most glaring symptom of our incorrectly scribbling into produced binaries is that pretty much 100% NixOS VM tests failed and probably NixOS failed to boot although I don't know that I bothered checking the latter. I think the self-check at end of producing the extras for stage 1 is where it crashed.
