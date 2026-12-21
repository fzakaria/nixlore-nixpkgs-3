From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-26.11] wordpress: add new release, update packages
Date: Mon, 21 Dec 2026 00:15:51 +0000
Message-ID: <599850.c7897411847@nixpkgs.nixlore.dev>
In-Reply-To: <599850@nixpkgs.nixlore.dev>
References: <599850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599850#issuecomment-7897411847
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically everything BUT 7.2 is EOL, so I don't know why this is how it's historically been done in nixpkgs, but they still backport on a best-effort basis very often (where they announce something along the lines of "As a courtesy, this security patch has been backported to all backportable branches"), which is probably part of why it works like this. Do you want me to have something like:

```nix
problems.deprecated = optional (lib.versionOlder finalAttrs.version "7.2") {
  message = "Upstream has archived this release branch and only provides updates on a best-effort basis.";
  urls = [ "https://wordpress.org/download/releases/" ];
};
```
