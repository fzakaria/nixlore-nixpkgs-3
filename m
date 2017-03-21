From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex fails to start due to permissions problem
Date: Tue, 21 Mar 2017 18:59:18 +0000
Message-ID: <24090.c288183971@nixpkgs.nixlore.dev>
In-Reply-To: <24090@nixpkgs.nixlore.dev>
References: <24090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24090#issuecomment-288183971
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I suggest that you look at the systemd configuration in
`nixpkgs/nixos/modules/services/misc/plex.nix`.  You probably want to
run this as a system service via:

~~~
services.plex.enable = true;
~~~
