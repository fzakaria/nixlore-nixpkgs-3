From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Mon, 18 May 2020 09:31:16 +0000
Message-ID: <88023.c630063247@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-630063247
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with having it in `pname` is that there is no longer a nice way to get the project name. You can only try stripping `-unstable` and hope the project name did not contain it.

To repeat myself from https://github.com/NixOS/nixpkgs/pull/86430#issuecomment-622981031, I think we should stop using `parseDrvName`. It sort of works for nix-env but not for anything else.
