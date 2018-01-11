From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: enforce python-modules path
Date: Thu, 11 Jan 2018 08:39:31 +0000
Message-ID: <33725.c356864010@nixpkgs.nixlore.dev>
In-Reply-To: <33725@nixpkgs.nixlore.dev>
References: <33725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33725#issuecomment-356864010
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think of this solution?

I like the idea of enforcing it, because not everyone reads the docs or the header of `python-packages.nix`. I have been thinking of  having a bot for making such kinds of checks.

The part that maybe creates *more* confusion is the `${name}` and the omission of a path. Is the name the `pname`? What if that suddenly does not work because the `pname` starts with capital letter and the folder does not. And where does it get the expression from? 

> I guess the other option is, why don't we put this inventory file under pkgs/development/python-modules/default.nix ? Then it would be fairly obvious that it's acting as an inventory.

This would indeed solve the latter issue.

> `awscli` and `aws_shell` are CLI programs that just happen to be written in python so I don't really think they belong in the python-modules directory.

This is the real issue. I don't think the issue is that people want to import from other locations, I think the issue is that people are not aware of the reason and the difference that is made between applications and libraries.
