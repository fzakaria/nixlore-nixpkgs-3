From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: test full disk encryption with both luks formats
Date: Wed, 18 Oct 2023 14:43:01 +0000
Message-ID: <85154.c1768618909@nixpkgs.nixlore.dev>
In-Reply-To: <85154@nixpkgs.nixlore.dev>
References: <85154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85154#issuecomment-1768618909
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've adapted this to use FDE test by @rnhmjoj but the `LUKS2` variant with `--type=LUKS2 --pbkdf pbkdf2` takes 10 times longer to fully execute (around 45 minutes, compared to 5 minutes of the original test using LUKS1).

It seems to consistently hang early in boot (Linux 6.1)
```
boot-after-install # [    1.309611] cdrom: Uniform CD-ROM driver Revision: 3.20
boot-after-install # [  737.820858] Key type encrypted registered
```

so no dice again. Keeping as draft..
