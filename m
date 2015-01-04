From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "sudo modprobe" fails on NixOS, wrongly tries to access /lib/modules
Date: Sun, 04 Jan 2015 18:15:47 +0000
Message-ID: <5492.c68642587@nixpkgs.nixlore.dev>
In-Reply-To: <5492@nixpkgs.nixlore.dev>
References: <5492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5492#issuecomment-68642587
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin: Interesting. I will do a test with sessionVariables soon.

Ah, there is a wrapped modprobe? I see it now, but it seems the non-wrapped modprobe is first in PATH:

```
$ which -a modprobe
/run/current-system/sw/bin/modprobe
/run/current-system/sw/sbin/modprobe
```

I checked my configuration.nix and I didn't find anything suspicious, so I guess every NixOS system has this? The "bin" version is not wrapped, the "sbin" version is.

Explicitly calling the "sbin" version (the wrapped one) doesn't break with sudo, as one would expect since it hardcodes $MODULE_DIR.
