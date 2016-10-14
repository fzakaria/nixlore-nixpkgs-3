From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to Python 3 as default install
Date: Fri, 14 Oct 2016 09:38:23 +0000
Message-ID: <18185.c253754591@nixpkgs.nixlore.dev>
In-Reply-To: <18185@nixpkgs.nixlore.dev>
References: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185#issuecomment-253754591
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could create a `python3` branch where we set `python = python3` and fix whatever we need to fix. 

One possible issue I could see is that, because `${python3/bin/python}` does not exist, there will be a lot of shebangs that will not be patched. As @aneeshusa and I wrote we could create the symlink in the Python 3 expressions. Even so, I think it would be a good idea to let patchShebangs raise an exception when it is not able to patch a shebang.
