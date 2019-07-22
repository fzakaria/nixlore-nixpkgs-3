From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: allow configuration of net frontend and backend
Date: Mon, 22 Jul 2019 02:25:44 +0000
Message-ID: <65212.c513616709@nixpkgs.nixlore.dev>
In-Reply-To: <65212@nixpkgs.nixlore.dev>
References: <65212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65212#issuecomment-513616709
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how did it work before?

The Qemu wiki has a page on [Networking][] which explains things better than I can, but the super short version is: the old command line used the legacy option `-net nic,...` to configure both frontend and backend. Specifying just `-device TYPE,netdev=net0` is defining a frontend for a non-existent backend `net0`. The netboot tests passed by defining the corresponding backend with `-netdev user,id=net0,...`.

[Networking]: https://wiki.qemu.org/Documentation/Networking
