From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 15
Date: Thu, 29 Dec 2016 11:49:44 +0000
Message-ID: <21457.c269619564@nixpkgs.nixlore.dev>
In-Reply-To: <21457@nixpkgs.nixlore.dev>
References: <21457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21457#issuecomment-269619564
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat / @aneeshusa -- they don't create any sort of `--with-systemd` flag. That patch was rejected. The change they made makes it properly realize it is already backgrounded and not background itself if it is called by an init system. That is why my patch works, without adding a --with-systemd flag.
