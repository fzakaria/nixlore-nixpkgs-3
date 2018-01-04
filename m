From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2017.12.23 -> 2017.12.31
Date: Thu, 04 Jan 2018 12:58:01 +0000
Message-ID: <33413.c355275929@nixpkgs.nixlore.dev>
In-Reply-To: <33413@nixpkgs.nixlore.dev>
References: <33413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33413#issuecomment-355275929
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 phantomjs is only (currently) used for the openload plugin, but it does have its version checked in the plugin independent code:

https://github.com/rg3/youtube-dl/blob/54009c246e8eed38cfa8dc3eecb5619c1c81a1f2/youtube_dl/YoutubeDL.py#L2249

Since there aren't a lot of depedencies in there, that's what convinced me to make it available by default.

It does work if you add phantomjs to the same environment with nix-env or e.g. `nix-shell -p youtube-dl -p phantomjs`, so this just slightly improves ease of use.

I don't see a `youtube-dl-light`, do you mean we should add one?
