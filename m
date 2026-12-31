From: "Luvrok" <Luvrok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: pin browser and office engine trust hashes on Linux
Date: Thu, 31 Dec 2026 14:09:35 +0000
Message-ID: <609798.c8256202165@nixpkgs.nixlore.dev>
In-Reply-To: <609798@nixpkgs.nixlore.dev>
References: <609798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609798#issuecomment-8256202165
X-GitHub-Login: Luvrok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delafthi one thing I noticed while thinking about this: an updater only in `opencode-desktop` probably wont get run on its own. Its version comes from `opencode`, so after an `opencode` bump nothing would trigger the desktop script and the pins would go stale again.

I think its better to put the updater in `opencode`'s update script instead (same way `headlamp-server` updates `headlamp` and `headlamp-frontend`): bump `opencode`, update `opencode-desktop`'s `cargoHash` and refresh the engine pins in one go. Then `update.nix opencode` keeps both packages and the pins in sync.

I can do that in this PR: put the updater in opencode's update script instead of opencode-desktop's and let it update both packages and the pins. It only changes passthru.updateScript, not the build. Would that be okay?
