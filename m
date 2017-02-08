From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell sets $PYTHONPATH, normal environment does not
Date: Wed, 08 Feb 2017 14:01:43 +0000
Message-ID: <22548.c278336327@nixpkgs.nixlore.dev>
In-Reply-To: <22548@nixpkgs.nixlore.dev>
References: <22548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22548#issuecomment-278336327
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whenever a program needs another program during runtime, we wrap the first with a wrapper that adds the second program to `PATH`. With Nix you can have multiple Python environments simultaneously, much like `virtualenv`. Now, I don't know how you use `CoVim` and what Python environment you expect it to use.

If the vim file has calls `python`, and you have the Python environment installed in your profile, as you described, then vim should be able to find it and everything should work. `PYTHONPATH` is indeed still empty, because we don't use it at all.

Anyway, I'm not really familiar with vim or Vundle so I can't help you much there. I am closing this issue because its not a Nixpkgs issue, but if you have more questions, feel free to write them here. For a question like this you might also want to write to the nix-dev list.
