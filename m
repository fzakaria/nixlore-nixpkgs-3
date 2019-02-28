From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible error following multiple relative symlinks from /etc
Date: Thu, 28 Feb 2019 06:13:00 +0000
Message-ID: <56278.c468151119@nixpkgs.nixlore.dev>
In-Reply-To: <56278@nixpkgs.nixlore.dev>
References: <56278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56278#issuecomment-468151119
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out, my case was caused by the combination of this and ```services.xserver.exportConfiguration = true;``` - changing this to false made things work again.
