From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: patch missing udev option
Date: Wed, 07 Nov 2018 23:31:44 +0000
Message-ID: <49367.c436816610@nixpkgs.nixlore.dev>
In-Reply-To: <49367@nixpkgs.nixlore.dev>
References: <49367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49367#issuecomment-436816610
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you already test this ? 
```
services.udev.extraRules = ''
  KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput"
'';
```

I don't have the time to test it right now, so I don't know how it will react when the nearly same rule is already defined in another udev rule file.

But I agree that we could let the Steam package untouched and add this rule in the steam-hardware module
