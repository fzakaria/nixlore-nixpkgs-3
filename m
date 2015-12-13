From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build util-linux with systemd support.
Date: Sun, 13 Dec 2015 15:30:00 +0000
Message-ID: <11637.c164268114@nixpkgs.nixlore.dev>
In-Reply-To: <11637@nixpkgs.nixlore.dev>
References: <11637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11637#issuecomment-164268114
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman IIUC The problem is that making util-linux depend on systemd would create a circular dependency. So @Mathnerd314 is suggesting that the explicit dependency `systemd -> utillinux` be removed so that the dependency `utillinux -> systemd` can be added, as this is a build dependency where as the `systemd -> utillinux` is only a runtime dependency.
