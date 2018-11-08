From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: patch missing udev option
Date: Thu, 08 Nov 2018 00:16:37 +0000
Message-ID: <49367.c436825950@nixpkgs.nixlore.dev>
In-Reply-To: <49367@nixpkgs.nixlore.dev>
References: <49367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49367#issuecomment-436825950
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyanloutre Well I can't really test this because the ACL's now persist even if I have neither this PR or that line. Maybe I need to reboot?

But I'm 99% sure that 

```nix
services.udev.extraRules = ''
  KERNEL=="uinput", SUBSYSTEM=="misc", OPTIONS+="static_node=uinput"
'';
```
should work. All matching udev rules just get applied at the same time and the `+=` operator does the adding thing.
