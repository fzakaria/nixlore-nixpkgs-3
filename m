From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smokeping: init at 2.6.11
Date: Tue, 04 Oct 2016 15:38:15 +0000
Message-ID: <17090.c251425686@nixpkgs.nixlore.dev>
In-Reply-To: <17090@nixpkgs.nixlore.dev>
References: <17090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17090#issuecomment-251425686
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kvz no problem to mention me here. I'll update my profile to expose email, I didn't realize that was hidden and there's no real reason for that.

The cached images should already be available to nginx at `/var/lib/smokeping/cache` without changing anything else, but I haven't tested it that way. If you had a config snippet to share to duplicate, I'd be glad to look at it.

As for fping, I noticed that earlier when I rolled it out to another machine. I have a fix for that, I've just been busy the past month and haven't had the time to do some final testing and send a PR upstream. https://github.com/cransom/nixpkgs/commit/dd75991ac80ef806f05008422874eb362100b753 is that fix and you can see it's due to fping not being setuid.
