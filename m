From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache: strip extra dirs.
Date: Tue, 19 Apr 2016 16:18:23 +0000
Message-ID: <14823.c212001991@nixpkgs.nixlore.dev>
In-Reply-To: <14823@nixpkgs.nixlore.dev>
References: <14823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14823#issuecomment-212001991
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only problem with stripping everything is that it will give a lot of pointless warnings about non-ELF files. That could be solved by using the `isELF` function, as the separate-debug-info.sh and patchelf setup hooks do.
