From: "caadar" <caadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminus-font: enable characters variants switching
Date: Fri, 18 Oct 2019 05:56:22 +0000
Message-ID: <63724.c543526003@nixpkgs.nixlore.dev>
In-Reply-To: <63724@nixpkgs.nixlore.dev>
References: <63724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63724#issuecomment-543526003
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be users should use something like
```nix
  nixpkgs.overlays = [(self: super: {
    terminus_font = super.terminus_font.overrideAttrs (_: {
      patchPhase = super.terminus_font.patchPhase + ''
        patch -p1 -i alt/ge2.diff
        patch -p1 -i alt/ij1.diff
        patch -p1 -i alt/ll2.diff
        patch -p1 -i alt/td1.diff
      '';
    });
  })];
```
and options for Terminus font not needed?
