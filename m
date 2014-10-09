From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysstat FTBFS on linux (non-nixos) hosts
Date: Thu, 09 Oct 2014 17:22:15 +0000
Message-ID: <4441.c58544948@nixpkgs.nixlore.dev>
In-Reply-To: <4441@nixpkgs.nixlore.dev>
References: <4441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4441#issuecomment-58544948
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`DESTDIR` will probably interfere with other aspects of make install. Instead, we should just patch out bits of the makefile that affect system state like the call to systemctl.
