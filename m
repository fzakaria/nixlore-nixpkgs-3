From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read-only etc
Date: Thu, 09 Nov 2017 20:06:46 +0000
Message-ID: <3192.c343275770@nixpkgs.nixlore.dev>
In-Reply-To: <3192@nixpkgs.nixlore.dev>
References: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192#issuecomment-343275770
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Writable `/etc` is useful for recovery, e.g. when DNS server is broken, and adding `networking.nameservers` to config causes dependency on packages that have not been downloaded yet. The only way I see out of this situation is by manually editing `/etc/resolv.conf`, but do tell me if there's something I'm not aware of.
