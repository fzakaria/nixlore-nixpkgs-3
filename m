From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: link to zstd (split zstd output)
Date: Mon, 10 Feb 2020 19:07:37 +0000
Message-ID: <78910.c584299283@nixpkgs.nixlore.dev>
In-Reply-To: <78910@nixpkgs.nixlore.dev>
References: <78910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78910#issuecomment-584299283
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would personally like get rid of `.a` from default outputs, as it increases sizes significantly.  I can't say I know a very good workflow how to deal with static libs due to various technical issues, but generally it seems best to have dynamic and static libs produced in separate builds (you want different `*.pc`, etc.)  :thinking:  `pkgs/top-level/static.nix` could be a nice inspiration.
