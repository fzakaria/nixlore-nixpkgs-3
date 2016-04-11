From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra failing to start on 16.03
Date: Mon, 11 Apr 2016 08:31:17 +0000
Message-ID: <14540.c208228254@nixpkgs.nixlore.dev>
In-Reply-To: <14540@nixpkgs.nixlore.dev>
References: <14540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14540#issuecomment-208228254
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kototama 

> I also tried to install the rencode Python module as a fix ; without success.

That would not work in Nix. Even though you would have `rencode` in your profile, the module is not on your `PYTHONPATH` or in any relevant `pth` file. If `rencode` is needed, it should be made a dependency of `xpra`.

@abbradar added this package to PYTHONPATH in his branch.
