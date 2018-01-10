From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Wed, 10 Jan 2018 14:50:31 +0000
Message-ID: <33700.c356624667@nixpkgs.nixlore.dev>
In-Reply-To: <33700@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#issuecomment-356624667
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that NixOps should probably not always set `pkgs` by default, because that's a breaking change. Instead it should provide an opt-in mechanism. The opt-in setting can exist at the network level, machine level or both. Opting out is always possible at the machine level by settings `nixpkgs.pkgs = null`.
