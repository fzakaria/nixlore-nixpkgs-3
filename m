From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 53 -> 54
Date: Thu, 20 Oct 2016 08:43:56 +0000
Message-ID: <19565.c255045461@nixpkgs.nixlore.dev>
In-Reply-To: <19565@nixpkgs.nixlore.dev>
References: <19565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19565#issuecomment-255045461
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing from https://github.com/NixOS/nixpkgs/issues/19678, shall we use this PR as a ticket for the chromium transition?

I took @aszlig 's work on porting to GN and tried to get it built: https://github.com/bendlas/nixpkgs/tree/chromium-gn
It compiles, but there is an rpath issue with linking, that I _think_ I've identified as: https://github.com/NixOS/nixpkgs/issues/19680
If nobody beats me to it, I'll try to create a temporary gcc wrapper for chromium to deal with this until the issue is resolved.

I added a commit to deactivate PepperFlash, but for a complete port we'll probably need distribute NPAPI flash: https://blogs.adobe.com/flashplayer/2016/08/beta-news-flash-player-npapi-for-linux.html
