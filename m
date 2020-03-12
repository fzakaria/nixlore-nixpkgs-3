From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonMinimal: don't include site-customise
Date: Thu, 12 Mar 2020 16:51:07 +0000
Message-ID: <82405.c598295385@nixpkgs.nixlore.dev>
In-Reply-To: <82405@nixpkgs.nixlore.dev>
References: <82405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82405#issuecomment-598295385
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With @grahamc's change to the python3 expression I think we could add a `bootstrapPython` like this:
```
bootstrappingPython = python3Minimal.override { includeSiteCustomize = false; };
```
which still makes it possible to use `python3Minimal` with packages without causing spurious mass-rebuilds.

Obviously I'd like @LnL7 to chime in on this.
