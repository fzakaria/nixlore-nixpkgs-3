From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: move expressions from `python-packages.nix` to `python-modules`
Date: Sun, 29 Oct 2017 13:42:02 +0000
Message-ID: <30929.c340263215@nixpkgs.nixlore.dev>
In-Reply-To: <30929@nixpkgs.nixlore.dev>
References: <30929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30929#issuecomment-340263215
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command to generate list of people that have packages that need to be moved
```
cat pkgs/top-level/python-packages.nix | grep maintainers | grep -oP '\[\K[^\]]+' | sed -e 's/maintainers.//' | sed -e 's/stdenv.lib.//' | sed -e 's/\s\+/\n/g'  | tr -d [:blank:] | grep . | sort | uniq | sed -e 's/^/@/'
```
