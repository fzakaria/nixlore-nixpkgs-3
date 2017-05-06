From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdajackretask (from alsaTools) segfaults
Date: Sat, 06 May 2017 16:39:33 +0000
Message-ID: <25558.c299651500@nixpkgs.nixlore.dev>
In-Reply-To: <25558@nixpkgs.nixlore.dev>
References: <25558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25558#issuecomment-299651500
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace suggests that the problem could be missing user_pin_config files in the `/sys/class/sound/hw*` folders.

I tried bumping alsaTools to 1.1.3, but the problem persists.
