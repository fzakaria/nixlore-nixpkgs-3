From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromBitbucket: url split in two when there is a space in rev
Date: Thu, 22 Feb 2024 03:33:47 +0000
Message-ID: <29733.c1958594360@nixpkgs.nixlore.dev>
In-Reply-To: <29733@nixpkgs.nixlore.dev>
References: <29733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29733#issuecomment-1958594360
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trivially fixed by replacing [pkgs/build-support/fetchbitbucket/default.nix:8](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchbitbucket/default.nix#L8) with `  url = "https://bitbucket.org/${owner}/${repo}/get/${lib.strings.escapeURL rev}.tar.gz";`

however, the original repo seems to no longer exist, so i'm not sure how much merit this has
