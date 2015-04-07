From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't fail if the default value of an option for the manual cannot be evaluated.
Date: Tue, 07 Apr 2015 11:47:08 +0000
Message-ID: <6218.c90521271@nixpkgs.nixlore.dev>
In-Reply-To: <6218@nixpkgs.nixlore.dev>
References: <6218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6218#issuecomment-90521271
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea. If option defaults give evaluation errors, they should be fixed, not silently ignored.

Also, I'm not sure what using `deepSeq` will do for evaluation performance.
