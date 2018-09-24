From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add hostname to /etc/hosts by default, simplify
Date: Mon, 24 Sep 2018 07:22:26 +0000
Message-ID: <47241.c423893208@nixpkgs.nixlore.dev>
In-Reply-To: <47241@nixpkgs.nixlore.dev>
References: <47241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47241#issuecomment-423893208
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can make localhost not in top of /etc/hosts:
```
10.0.0.1 xxx
127.0.0.1 localhost
```
Then `localhost` becomes a bit floating - if you add `networking.hosts."4.x.x.x" = "localhost"`, localhost will resolve to 127.0.0.1, but if you add `networking.hosts."10.x.x.x" = "localhost"`, localhost will resolve to 10.x.x.x

Probably add assert and warning that forbids redefining localhost in `networking.hosts`? On `master` both would result to localhost = 127.0.0.1
