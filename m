From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a python package without adding it to PYTHONPATH
Date: Thu, 03 Dec 2015 23:15:35 +0000
Message-ID: <11423.c161819805@nixpkgs.nixlore.dev>
In-Reply-To: <11423@nixpkgs.nixlore.dev>
References: <11423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11423#issuecomment-161819805
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar no, completely independently of NixOS.

Let's say for example that I'm a package and I want `ansible` in my `propagatedBuildInputs` (or just `buildInputs`), but only because I'm calling its command-line interface. Let's also say that `ansible` depends on different versions of python packages than ones I'm using. Because it gets automatically added to my `PYTHONPATH`, `catch_conflicts.py` will go and complain that I have a conflict, even though it's not a real conflict.

Does that make sense? I can obviously work around it, but I was wondering if there was a nicer way.
