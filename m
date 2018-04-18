From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix install script errors on high sierra 10.13.4 (17E199)
Date: Wed, 18 Apr 2018 19:04:39 +0000
Message-ID: <39115.c382495428@nixpkgs.nixlore.dev>
In-Reply-To: <39115@nixpkgs.nixlore.dev>
References: <39115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39115#issuecomment-382495428
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also output of these two commands:

```
$ umask
$ spctl --status
```

We've had a few reports of issues on macOS installation but they can be hard to reproduce. Sometimes things like Gatekeeper will interfere in running unsigned binaries. This can be especially true with corporate Macs that have "Configuration Profiles" from JAMF. Eventually I want to start codesigning the installer (if it's possible to codesign a set of shell scripts).

https://github.com/NixOS/nix/issues/1727
https://github.com/NixOS/nix/issues/1684
https://github.com/NixOS/nix/issues/1582
