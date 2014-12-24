From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers = false, but users can still set their passwords
Date: Wed, 24 Dec 2014 05:40:47 +0000
Message-ID: <5459.c68028251@nixpkgs.nixlore.dev>
In-Reply-To: <5459@nixpkgs.nixlore.dev>
References: <5459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5459#issuecomment-68028251
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try adding `passwd` to `environmant.systemPackages`
(well, actually the `shadow` package) and 
`security.setuidPrograms`? Maybe you would need to 
`mount --bind` a writeable copy of `/etc/shadow` over 
generated `/etc/shadow`. 

It won't work across rebuilds/reboots, but if it works at least
temporarily, we would know whether a simple fix is enough.
