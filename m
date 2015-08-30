From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Sun, 30 Aug 2015 08:03:12 +0000
Message-ID: <9073.c136096350@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-136096350
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is run exactly once for each system & user you have. The script that is run can be git clones, mr commands whatever. So it is not his patch or git/mr, but this patch together with git/mr.

It is really just a minor feature, because you could of course run nixos-install  and afterwards a script which sets up home directories. But with this patch you have everything in one place, which is in the spirit of nixos, I think. For example if you want to remove a user for your setups, you do this in one place instead of in two. If you add a new user to your configuration and have the git repo on your server already, then all you need to to is add the user to your configuraion.nix file and nix takes care of everything.
- One command installation
- Integrated user management includes setting up home directories

Whether you find this useful or not depends on your workflow. But what is nice - not even does it cost you nothing if you don't use it, it even costs you nothing if you use it. Because if the home directories are already present ( a check that is run already) nothing happens.

Also this patch it is not necessarily your system or this patch, there could easily be both and people choose what they prefer.
