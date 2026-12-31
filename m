From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: pin browser and office engine trust hashes on Linux
Date: Thu, 31 Dec 2026 12:56:07 +0000
Message-ID: <609798.r6574286052@nixpkgs.nixlore.dev>
In-Reply-To: <609798@nixpkgs.nixlore.dev>
References: <609798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609798#pullrequestreview-6574286052
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would maybe keep the pins in a small `engine-pins.json` file and load them with `lib.importJSON`. Then an updater in `passthru.updateScript` that runs the script from `${opencode.src}` for `x86_64-linux` and `aarch64-linux` then updates the hashes with `jq`.
