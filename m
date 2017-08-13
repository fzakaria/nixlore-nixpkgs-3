From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 16:56:21 +0000
Message-ID: <28228.c322053390@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322053390
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […] I do think that merging the two sounds plausible […]

```nix
  (if pathExists overlayNix then import overlayNix else []) ++
  (if pathExists overlayDir then overlays overlayDir else [])
```
