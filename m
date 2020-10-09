From: "jktjkt" <jktjkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminus-font: enable characters variants switching
Date: Fri, 09 Oct 2020 11:26:16 +0000
Message-ID: <63724.c706126143@nixpkgs.nixlore.dev>
In-Reply-To: <63724@nixpkgs.nixlore.dev>
References: <63724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63724#issuecomment-706126143
X-GitHub-Login: jktjkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case someone lands here when looking for these options, I'm posting what actually works for me on `nixpkgs-unstable` today. The way patches are managed has changed, that package doesn't use `patchPhase`, and it's now:

```nix
self: super:
{

  terminus_font = super.terminus_font.overrideAttrs (_: {
      patches = [
        "alt/ll2.diff"
	"alt/td1.diff"
      ];
    });
}
```
It's enough to put that into `~/.config/nixpkgs/overlays/extra-packages/default.nix`.

I think this demonstrates quite nicely that there's *some* churn in these options, so I think adding per-package options is a cleaner option here. Too bad that even these options are apparently totally undocumented...
