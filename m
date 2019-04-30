From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Tue, 30 Apr 2019 12:42:21 +0000
Message-ID: <56265.c487936452@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-487936452
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erikarvstedt `units/systemd-tmpfiles-setup.service.in` from systemd source has

```
Before=sysinit.target shutdown.target
```

while `systemctl cat systemd-tmpfiles-setup.service` on my system only says:
```
Before=shutdown.target
```

I guess, having sysinit.target in there should fix that too.

Our [systemd fork](https://github.com/nixos/systemd) still has [this patch](https://github.com/NixOS/systemd/commit/d046688224cfc49a584bda0415b710d90649ab52) on top.

I guess we want to fix the nixops issue mentioned in the commit message in a different way, other by breaking systemd-tmpfiles ;-)

cc @Mic92 @andir @edolstra
