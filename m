From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pulseaudio: Update from 4.0 to 5.0"
Date: Sun, 04 May 2014 05:56:14 +0000
Message-ID: <2421.c42125044@nixpkgs.nixlore.dev>
In-Reply-To: <2421@nixpkgs.nixlore.dev>
References: <2421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2421#issuecomment-42125044
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked whether I can reproduce it and Chromium tries to `dlopen()` libpulse, which fails because the library is neither in `propagatedBuildInputs` nor is it directly linked. Fix is on its way, getting some sleep while builds are running and getting back to you later.
