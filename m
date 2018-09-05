From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils and gcc manpages hidden by wrappers
Date: Wed, 05 Sep 2018 19:29:33 +0000
Message-ID: <43547.c418853096@nixpkgs.nixlore.dev>
In-Reply-To: <43547@nixpkgs.nixlore.dev>
References: <43547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43547#issuecomment-418853096
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra

> Don't worry, I have no desire to contribute to SLNOS.

My point is that a polite way do a revert of a recently discussed and accepted change is, at the very least, to make a PR and mention the author of the changes in question.

I think that shooing PRs with "this needs mode discussion, hence this needs to go through RFC process" while commiting reverts straight to master without discussion is hypocrisy.

> so `nix-shell -p stdenv.cc.man` works

That, and it also allows to control things directly via `outputsToInstall` which is used by `documentation` module of NixOS. Without the symlinking change that module can't do its thing for `environment.systemPackages = [ binutils gcc ];`
