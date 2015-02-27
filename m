From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reloading container fails due to su not being in PATH
Date: Fri, 27 Feb 2015 12:01:59 +0000
Message-ID: <5179.c76384547@nixpkgs.nixlore.dev>
In-Reply-To: <5179@nixpkgs.nixlore.dev>
References: <5179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5179#issuecomment-76384547
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, you're able to run `nixos-container root-login foo` from shell, whereas the reload script isn't able to.
The alternative would be to set `/var/setuid-wrappers` in PATH when doing the reload, but I think explicitly using the setuid su path in nixos-container.pl is fine, as after all we're sure the container system is nixos.
Feel free to open a PR for this.
