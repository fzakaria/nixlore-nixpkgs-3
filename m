From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl fails to build on nixos-unstable
Date: Wed, 17 Apr 2019 04:39:45 +0000
Message-ID: <59757.c483934210@nixpkgs.nixlore.dev>
In-Reply-To: <59757@nixpkgs.nixlore.dev>
References: <59757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59757#issuecomment-483934210
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, for those with the problem, you can skip the tests via
```
        pycurl = pythonsuper.pycurl.overrideAttrs (oa: {
          doCheck = false;
          installCheckPhase = false;
        });

```
