From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fhs-chrootenv: XDG_RUNTIME_DIR needed for pulseaudio
Date: Sat, 14 Sep 2013 11:50:03 +0000
Message-ID: <962.c24443665@nixpkgs.nixlore.dev>
In-Reply-To: <962@nixpkgs.nixlore.dev>
References: <962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/962#issuecomment-24443665
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg This _is_ inheriting its value from the host system, I just accidentally committed the hard-coded path on my system. Every application that needs pulse-audio needs to inherit this variable, so I thought inheriting it by default would be good. But in the end what I _really_ want is a wrapper such that i can run "steam" and it will load the chroot, drop root privileges, and run the actual steam.
