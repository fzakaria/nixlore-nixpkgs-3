From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Provide users.setupHomeScript option
Date: Sat, 22 Aug 2015 19:17:22 +0000
Message-ID: <9073.c133742618@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073#issuecomment-133742618
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The pam approach with /etc/skel isn't quite flexible, as all users
> will get the same files. ...

Quite a while ago when I thought about implementing something like this
my idea was to have something like the following in `configuration.nix`:

  users.extraUsers.username.dotfiles = {
    ".zshrc".text = ...;
    ".vimrc".text = ...;
  }

which would hash all these the files and generate a login script which
would store these hashes in `~/.nix-dotfiles` like this:

  <hash> .zshrc
  <hash> .vimrc
  ...

or maybe

  <hash> </nix/store/path> .zshrc
  <hash> </nix/store/path> .vimrc
  ...

(for diffs, see below)

and update dotfiles with an init script using the following rules:
- there's a new version of `.nix-dotfiles` available, (*) all the files
  listed in the old `.nix-dotfiles` did not change (their hashes are the
  same as recorded in the old `.nix-dotfiles`) -- write `.nix-dotfiles`
  and update all the things that changed hashes,
- there's a new version of `.nix-dotfiles` available, (*) but some files
  have been changed by the user (their hashes differ from what is
  recorded in the old `.nix-dotfiles`) -- print a warning with all the
  changes (e.g. diffs) and do nothing (this is the only correct way to
  do it, since updates have to be atomic to work in the most general
  case),
- there's a new version of `.nix-dotfiles` available, but there's no old
  `.nix-dotfiles` in user's home -- write `.nix-dotfiles` and apply one
  of the two rules above, reading them from the (*),
- else -- do nothing.

This has all the advantages of plain text dotfiles (e.g. you can hack
them) with the power of nix on top.

I got lazy.
