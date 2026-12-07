From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting libglvnd as a opengl driver does not put other OpenGL drivers in /run/opengl-driver
Date: Mon, 07 Dec 2026 13:49:31 +0000
Message-ID: <87470.c7484079961@nixpkgs.nixlore.dev>
In-Reply-To: <87470@nixpkgs.nixlore.dev>
References: <87470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87470#issuecomment-7484079961
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reporter found this was a configuration misunderstanding: the iGPU drivers have to be added via `hardware.opengl.extraPackages` (now `hardware.graphics.extraPackages`).

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
