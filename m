From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Fri, 21 Aug 2015 20:51:13 +0000
Message-ID: <9073.c133560669@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-133560669
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pam approach with /etc/skel isn't quite flexible, as all users will get the same files. For the users.<user>.dotFiles approach, I think this would be quite cumbersome and also not very flexible. For example in my setup I have the script clone a private git repo into my home directory. How would you do this decoratively? I made a mistake calling it declarative in the documentation, it is not, but I believe this imperative way of setting up an initial home directory is very worthwhile and useful. Users typically don't manage their home directories in a declarative fashion.

It also imposes no overhead for already created home directories, meaning it does not affect nixos-rebuild's performance at all.

It is tempting to use a declarative approach for managing dot files, but on the other hand who wants to run nixos-rebuild switch every time you make a change to your .emacs?

I fixed the changelog entry.
