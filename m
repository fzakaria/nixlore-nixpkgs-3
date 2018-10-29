From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening a shell with a python library should display a big warning
Date: Mon, 29 Oct 2018 17:25:05 +0000
Message-ID: <49396.c434001272@nixpkgs.nixlore.dev>
In-Reply-To: <49396@nixpkgs.nixlore.dev>
References: <49396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49396#issuecomment-434001272
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, I don't see a reason not to implement it, especially with the fact someone is asking for it every year or so. 

It does not matter how often someone asks for it: it's the wrong solution to a problem which is caused by incorrect usage.

First of all, `nix-shell` is for development of a derivation. If you just want to run something, use `nix run`. Problem solved.

Second, separating Python 2 and 3 solves just a fraction of the issues. One can mix also various Python 2 environments, which will also cause trouble, though more likely silently. And for this we have a solution: `python.withPackages`.
