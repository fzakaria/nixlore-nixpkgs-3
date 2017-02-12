From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/generate-kde-plasma.sh is missing
Date: Sun, 12 Feb 2017 08:23:18 +0000
Message-ID: <22690.c279203915@nixpkgs.nixlore.dev>
In-Reply-To: <22690@nixpkgs.nixlore.dev>
References: <22690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22690#issuecomment-279203915
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use `maintainers/scripts/fetch-kde-qt.sh` and give as argument the tree that you like to change, e.g.
```
$ maintainers/scripts/fetch-kde-qt.sh pkgs/development/libraries/kde-frameworks/
```
Furthermore, before running this, you need to update the `fetch.sh` script, in this case
```
pkgs/development/libraries/kde-frameworks/fetch.sh
```

At least, that's how I understood it. I'm currently testing the Frameworks and Applications updates. @ttuegel mentioned yesterday we keep the current Plasma, 5.8 LTS.

In any case, that line should be fixed :)
