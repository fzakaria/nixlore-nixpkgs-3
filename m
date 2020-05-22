From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Herbstluftwm: 0.8.1 -> 0.8.2 + add test
Date: Fri, 22 May 2020 20:59:02 +0000
Message-ID: <87003.c632906696@nixpkgs.nixlore.dev>
In-Reply-To: <87003@nixpkgs.nixlore.dev>
References: <87003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87003#issuecomment-632906696
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `panel.sh` script path is hardcoded in the provided `autostart` script.
For me, this is not a big deal as I suppose that anyone using such window manager will make her own configuration.
This should be fixed upstream, but I can make a patch for it, like:
```
patchPhase = ''
  substituteInPlace share/autostart --replace /etc $out/etc
'';
```
But even with this patch, the script will fail with this message: `This script requires the textwidth tool of the dzen2 project.` and I don't want to include such false dependencies in the package's closure.
They could be added to the test though:
```
environment.systemPackages = [ pkgs.dzen2 ];
```

Is this what you noticed or did I miss something else?

([I found a comment](https://github.com/herbstluftwm/herbstluftwm/commit/8c78994ae73c3371cb9598bced8735c8a1ebf14e) `#For guix` while digging the provided script, and that made me happy.)
