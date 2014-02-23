From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restart nscd (if running) when interface comes up
Date: Sun, 23 Feb 2014 17:05:51 +0000
Message-ID: <1814.c35836562@nixpkgs.nixlore.dev>
In-Reply-To: <1814@nixpkgs.nixlore.dev>
References: <1814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1814#issuecomment-35836562
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should do it! systemd doesn't start services when you `systemctl reload` them, so this won't go starting nscd on systems that have it disabled.
