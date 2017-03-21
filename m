From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: enable texture floats by default
Date: Tue, 21 Mar 2017 16:49:50 +0000
Message-ID: <24162.c288142643@nixpkgs.nixlore.dev>
In-Reply-To: <24162@nixpkgs.nixlore.dev>
References: <24162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24162#issuecomment-288142643
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood: attributes in `all-packages.nix` are the main place, but we only do this for leaf packages.  For fontconfig, for example, we can't afford to build the whole reverse closure twice.  (One could do some hacky replacing, etc. but I don't like that.)
