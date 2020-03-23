From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: fix buildGoModule packages on darwin
Date: Mon, 23 Mar 2020 08:03:29 +0000
Message-ID: <83099.c602442589@nixpkgs.nixlore.dev>
In-Reply-To: <83099@nixpkgs.nixlore.dev>
References: <83099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83099#issuecomment-602442589
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was caused by propagatedBuildInputs not propagating from nativeBuildInputs.
We propagate those frameworks from the go compiler over buildGoModule to the packages.
