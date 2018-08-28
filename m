From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to Install PyTorch CUDA on non NixOS Machines
Date: Tue, 28 Aug 2018 20:56:06 +0000
Message-ID: <45692.c416737505@nixpkgs.nixlore.dev>
In-Reply-To: <45692@nixpkgs.nixlore.dev>
References: <45692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45692#issuecomment-416737505
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp seems to be down to this:

```
Error: failed to parse the list of possible procesors in /sys/devices/system/cpu/possible
Error: failed to parse the list of present procesors in /sys/devices/system/cpu/present
```

which would explain why it builds locally. I'll try removing just that test, and disabling tests in general if that doesn't work.

@kendricktan building pytorch is a bit fiddly, I recommend basing your derivation on the [existing package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pytorch/default.nix)
