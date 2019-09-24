From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl is broken when running NixOS tests interactively
Date: Tue, 24 Sep 2019 16:49:43 +0000
Message-ID: <69365.c534646756@nixpkgs.nixlore.dev>
In-Reply-To: <69365@nixpkgs.nixlore.dev>
References: <69365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69365#issuecomment-534646756
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the file is created, but is _empty_:

From the interactive VM:
```
> print($machine->succeed("wc /var/lib/nixos/uid-map"))
machine: must succeed: wc /var/lib/nixos/uid-map
machine: exit status 0
(0.01 seconds)
  0   0 665 /var/lib/nixos/uid-map
``
