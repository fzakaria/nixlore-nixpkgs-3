From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] kde-applications: 17.08.3 -> 17.12.0
Date: Thu, 21 Dec 2017 09:12:22 +0000
Message-ID: <32927.c353298442@nixpkgs.nixlore.dev>
In-Reply-To: <32927@nixpkgs.nixlore.dev>
References: <32927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32927#issuecomment-353298442
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Kdelibs are no more. So when doing `nix-shell -p nox --run "nox-review wip"` there is now an error:
```
error: attribute ‘kdelibs’ missing, at /home/gnidorah/tmp/nixpkgs/pkgs/applications/kde/default.nix:41:16
```
Perhaps you should remove all traces of kdelibs and fix packages using it (whatever is appropriate: build without kdelibs, mark as broken or even drop)
