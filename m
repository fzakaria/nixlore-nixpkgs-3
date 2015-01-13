From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sudo modprobe" fails on NixOS, wrongly tries to access /lib/modules
Date: Tue, 13 Jan 2015 18:14:42 +0000
Message-ID: <5492.c69791101@nixpkgs.nixlore.dev>
In-Reply-To: <5492@nixpkgs.nixlore.dev>
References: <5492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5492#issuecomment-69791101
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks for this issue. I kept trying to modprobe a module but it would always fail. Got it working by just letting environment variables through:

``` bash
sudo -E modprobe v4l2loopback
```

:fireworks:
