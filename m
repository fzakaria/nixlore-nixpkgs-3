From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: buildPythonPackage downloaded packages from PyPI
Date: Thu, 10 Dec 2015 14:57:25 +0000
Message-ID: <11599.c163650185@nixpkgs.nixlore.dev>
In-Reply-To: <11599@nixpkgs.nixlore.dev>
References: <11599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11599#issuecomment-163650185
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding

```
    printf "[easy_install]\n--allow-hosts=None" >> setup.cfg
```

to `installCheckPhase` doesn't seem to help.
http://pythonhosted.org/setuptools/easy_install.html#restricting-downloads-with-allow-hosts
