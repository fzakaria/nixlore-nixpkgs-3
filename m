From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: 1.5.9 -> 1.5.10
Date: Sat, 22 Feb 2020 17:36:21 +0000
Message-ID: <80648.c589979842@nixpkgs.nixlore.dev>
In-Reply-To: <80648@nixpkgs.nixlore.dev>
References: <80648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80648#issuecomment-589979842
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which ones? I've been something like running
```
(self: super: 
  riot-web = compressWeb (super.riot-web.overrideAttrs (oA: {
    installPhase = ''
      […]
    '';
  }));
  riot-desktop = super.riot-desktop.override { inherit (self) riot-web; };
)
```
for a while now and it seems to be working fine.
