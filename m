From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Mon, 07 Dec 2015 11:38:23 +0000
Message-ID: <11484.c162497538@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-162497538
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) It's still a broken implementation. Systemd should go in initrd. In the meanwhile you can as well mount stuff yourself with initrd hooks.

2) No your toposort is an improvement but it's not a solution, and might as well lead to other problems in ordering.

Clever discovery of dependencies in this context just doesn't work.
