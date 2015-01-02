From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix rtcwake(8) to search $PATH for shutdown(8)
Date: Fri, 02 Jan 2015 09:31:47 +0000
Message-ID: <5523.c68515728@nixpkgs.nixlore.dev>
In-Reply-To: <5523@nixpkgs.nixlore.dev>
References: <5523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5523#issuecomment-68515728
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better... Opens it up to some attacks (suppose there is a writable path in the rtcwake $PATH, then you could put a script called shutdown in there and it would be called as root) but not sure if that is a problem. 
I'd also patch reboot in this approach...
