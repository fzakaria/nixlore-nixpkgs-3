From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NAR_info_file_'xxx'_is_signed_by_unknown_key_=E2=80=98hydra?= =?utf-8?q?.nixos.org-1=E2=80=99;_ignoring?=
Date: Wed, 05 Aug 2015 20:41:10 +0000
Message-ID: <9129.c128141824@nixpkgs.nixlore.dev>
In-Reply-To: <9129@nixpkgs.nixlore.dev>
References: <9129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9129#issuecomment-128141824
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I have added to /etc/nixos/configuration.nix a line

```
  nix.binaryCachePublicKeys = [ "hydra.nixos.org-1:CNHJZBh9K4tP3EKF6FkkgeVYsS3ohTl+oS0Qa8bezVs=" ];
```

and it resolved the issue.

Probably it worth noting in error message where user can change list of keys?
