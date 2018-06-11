From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nixos-install & nixos-enter) Chroot cannot resolve dns names
Date: Mon, 11 Jun 2018 13:33:08 +0000
Message-ID: <39665.c396244410@nixpkgs.nixlore.dev>
In-Reply-To: <39665@nixpkgs.nixlore.dev>
References: <39665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39665#issuecomment-396244410
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying the below does work (so clearly something isn't right about the generated resolv.conf):

```
nixos-enter -c "echo nameserver 8.8.8.8 > /etc/resolv.conf; curl https://github.com"
... lots of html output as expected ...
```
