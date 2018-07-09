From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert removal of `linux_testing_bcachefs` from "linux: remove versions unmaintained upstream"
Date: Mon, 09 Jul 2018 18:19:00 +0000
Message-ID: <43257.c403572973@nixpkgs.nixlore.dev>
In-Reply-To: <43257@nixpkgs.nixlore.dev>
References: <43257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43257#issuecomment-403572973
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entire commit should be reverted because we really shouldn't remove packages on the stable branch. For example, it breaks
```
boot.kernelPackages = pkgs.linuxPackages_testing;
```
