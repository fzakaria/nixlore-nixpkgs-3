From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python development mode broken for src != ./.
Date: Tue, 10 Sep 2019 11:39:30 +0000
Message-ID: <68412.c529895562@nixpkgs.nixlore.dev>
In-Reply-To: <68412@nixpkgs.nixlore.dev>
References: <68412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68412#issuecomment-529895562
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python development mode is for when you're developing your project. In that case you can modify e.g. your code and use it directly. `nix-shell` is used for this as it can do impure things. The `src` attribute is however not used.

In your situation, we should check what the value of `src` is. 

Note that `src` may actually be in the store. What to do in that case? Abort? A work-around could be to copy it from the source in some temporary directory where you can edit and print the directory on the shell. Of course, at the end your changes could be lost, so what would you gain then.
