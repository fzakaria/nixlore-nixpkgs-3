From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd installation of docker is incomplete.
Date: Thu, 10 Oct 2019 23:34:41 +0000
Message-ID: <70407.c540840454@nixpkgs.nixlore.dev>
In-Reply-To: <70407@nixpkgs.nixlore.dev>
References: <70407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70407#issuecomment-540840454
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any harm shipping the socket unit file in the package directly.

Probably means we will have to change the docker NixOS module to not define this itself though. Instead you just set `systemd.packages = [ pkgs.docker ];` in the docker module on NixOS and I think stuff should then work.

Could you send a PR for at least the package fix? And I can then give you pointers on how to do the module fix too.
