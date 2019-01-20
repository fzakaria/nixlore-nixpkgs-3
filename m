From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Ulauncher
Date: Sun, 20 Jan 2019 14:33:13 +0000
Message-ID: <51049.c455871300@nixpkgs.nixlore.dev>
In-Reply-To: <51049@nixpkgs.nixlore.dev>
References: <51049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51049#issuecomment-455871300
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very late edit, I managed to change this after the build via:
```
  fixupPhase = ''
  substituteInPlace $out/lib/python2.7/site-packages/ulauncher/config.py --replace "/ulauncher-4.3.1.post4.data/data" "$out"
  '';
```
But last executable still cries:
```
Traceback (most recent call last):
  File "/nix/store/swibhfni1iys81y4fsvqzp5jw1aaqn31-ulauncher/bin/ulauncher", line 27, in <module>
    from ulauncher.main import main
ImportError: No module named ulauncher.main
```
