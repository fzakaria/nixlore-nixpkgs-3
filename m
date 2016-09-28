From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service fails to start on resume from suspend
Date: Wed, 28 Sep 2016 16:56:50 +0000
Message-ID: <19029.c250228534@nixpkgs.nixlore.dev>
In-Reply-To: <19029@nixpkgs.nixlore.dev>
References: <19029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19029#issuecomment-250228534
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

partOf will restart it if the device restarts, but not if the device goes away and then comes back, right? Maybe we want wantedBy for the device?

supplicant.nix has a shorter history and looks newer to me... Why do we even have two at all? @domenkozar should we remove one?
