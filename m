From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Tue, 30 Jan 2018 09:25:00 +0000
Message-ID: <17372.c361529616@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-361529616
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this error on HighSierra (10.13.3 (17D47)) with some operations of the `cvs` binary; all other binaries on the System work, though!
```bash
$ nix-env -q --installed | grep cvs
cvs-1.12.13
$ nix-channel --list
nixpkgs http://nixos.org/channels/nixpkgs-unstable
$ cvs
Usage: cvs [cvs-options] command [command-options-and-arguments]
  where cvs-options are -q, -n, etc.
    (specify --help-options for a list of options)
  {cut}
$ cvs login
Illegal instruction: 4
```
