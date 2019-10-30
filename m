From: "jbmusso" <jbmusso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arion package build failure on Mac Os X ("OSError: AF_UNIX path too long" error when building docker)
Date: Wed, 30 Oct 2019 11:30:19 +0000
Message-ID: <71993.c547857414@nixpkgs.nixlore.dev>
In-Reply-To: <71993@nixpkgs.nixlore.dev>
References: <71993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71993#issuecomment-547857414
X-GitHub-Login: jbmusso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the `system` parameter was missing on my setup - I'm unsure how I missed that part.
```
import <nixpkgs> { system = "x86_64-linux"; }
```
I confirm that [arion's "minimal" example as of yesterday](https://github.com/hercules-ci/arion/tree/24503bcbe57fd021857900137841e96d2b339c21/examples/minimal) now builds successfully using https://github.com/nix-community/linuxkit-nix as a remote builder.

Output of `nix-shell -p nix-info --run "nix-info -m"`:
```
- system: `"x86_64-darwin"`
- host os: `Darwin 18.6.0, macOS 10.14.5`
- multi-user?: `no`
- sandbox: `no`
- version: `nix-env (Nix) 2.3.1`
- channels(jb): `"nixpkgs-20.03pre196811.7818f30cc4b, nixos-19.03-19.03.173408.bd6ba87381e"`
- nixpkgs: `/Users/jb/.nix-defexpr/channels/nixpkgs`
```
Thanks for taking the time to look into this. I'm still getting started in nix and looking forward to contribute back.
