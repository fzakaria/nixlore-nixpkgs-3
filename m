From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4b-tool: init at 0.4.2
Date: Thu, 04 Jun 2020 19:19:59 +0000
Message-ID: <87957.c639065074@nixpkgs.nixlore.dev>
In-Reply-To: <87957@nixpkgs.nixlore.dev>
References: <87957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87957#issuecomment-639065074
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a fair point. I couldn't see many php packages using that appeoach so that's why I went with `php-packages.nix`. Looking at python packages, however, it does seem that your approach is taken in many cases - `httpie`, `certbot`, `streamlink` for example (but there are some exceptions, see `youtube-dl`).

Making this change would also allow for ~`fdkaac`~ `fdk-aac-encoder` and fdk-enabled ffmpeg to be optional, but default, dependencies. Most of the functionality of `m4b-tool` seems to require them but is is possible to perform some operations without. Saves users who know what they want a heavy footprint and possibly long build for `ffmpeg-full`. I'll start looking into it.
