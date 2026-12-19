From: "CoderDayton" <CoderDayton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Sat, 19 Dec 2026 03:04:24 +0000
Message-ID: <595036.c7859750780@nixpkgs.nixlore.dev>
In-Reply-To: <595036@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#issuecomment-7859750780
X-GitHub-Login: CoderDayton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219030424.5IxXpisGDYPo3xbN--EKtkTUKnO2UQXHbNyKoQxsOtg@z>

The patch looks right from my side. Nightcap only loads vulkan-loader, libglvnd, gamemode and ffmpeg by name at runtime, and everything else is linked normally.

Upstream mocktail isn't in nixpkgs, so I'd leave the binary name as is for now. The desktop entry runs mocktail, so renaming it would need that patched too.

nightcap-mac is a separate project with its own build, so it should be its own package. I'd like to add it as nightcap-mac later.
