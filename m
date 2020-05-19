From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow mpv to use youtube-dl provided at runtime
Date: Tue, 19 May 2020 06:20:41 +0000
Message-ID: <88136.c630608244@nixpkgs.nixlore.dev>
In-Reply-To: <88136@nixpkgs.nixlore.dev>
References: <88136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88136#issuecomment-630608244
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another possibility would be to change the package code to allow using `.override { youtube-dl = null; }`, so that we don't allow leaking in `youtube-dl` by default. Currently this override does not work as it makes an assertion fail.

I'm not sure what's the best solution.
