From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: doc: include all modules in manual generation
Date: Thu, 21 Feb 2019 21:03:59 +0000
Message-ID: <56020.c466165526@nixpkgs.nixlore.dev>
In-Reply-To: <56020@nixpkgs.nixlore.dev>
References: <56020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56020#issuecomment-466165526
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried building my system with this patch. Turns out, lots of my custom options are not documented, so I end up in:
```
error: Option `nixpkgs.latestPackages' has no description.
(use '--show-trace' to show detailed location information)
```
Fix was easy, add `description = "";` to all options, but still it required fixes. Perhaps gradual enable is needed - first add option with `false` as default, then set it by default true in `nixos-generate-config`, then change default after a few releases.
