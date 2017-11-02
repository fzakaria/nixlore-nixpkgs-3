From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] masterpdfeditor: init at 4.2.70
Date: Thu, 02 Nov 2017 05:43:49 +0000
Message-ID: <27790.c341323454@nixpkgs.nixlore.dev>
In-Reply-To: <27790@nixpkgs.nixlore.dev>
References: <27790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27790#issuecomment-341323454
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I just tried your branch installing masterpdfeditor from there, the build worked, but running the program results in:

```
Cannot mix incompatible Qt library (version 0x50901) with this library (version 0x50902)
zsh: abort      masterpdfeditor4
```

Looks like it requires some update to Qt. My current system nixpkgs commit is 8fefa85f5cc95a99c78776fdfb971deff3592cab while your branch is later.

There's still side-effects in this Qt package that won't work unless some other environment stuff is set.

This problem exists in other Qt packages as well: https://github.com/NixOS/nixpkgs/issues/30551

So I don't think the above problem should prevent this package from being accepted. This is a global problem for all qt packages in NixOS.
