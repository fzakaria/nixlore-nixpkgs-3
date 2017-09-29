From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: bytecode in /bin
Date: Fri, 29 Sep 2017 07:18:42 +0000
Message-ID: <29896.c333050719@nixpkgs.nixlore.dev>
In-Reply-To: <29896@nixpkgs.nixlore.dev>
References: <29896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29896#issuecomment-333050719
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this cache is created is because some of the files in `/bin` are scripts that end with `.py`. In case of Python 2 you will see `.pyc` files. This is an upstream "issue": setuptools should not allow any scripts ending with `.py`, but its a bit late for making such change.

We could however choose to remove the bytecode, but it would have a performance impact.
