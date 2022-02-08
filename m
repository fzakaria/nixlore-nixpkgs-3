From: "MitchellMcKenna" <MitchellMcKenna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git commands fail on OS X due to Apple's custom SSH config options
Date: Tue, 08 Feb 2022 02:29:16 +0000
Message-ID: <15686.c1032148699@nixpkgs.nixlore.dev>
In-Reply-To: <15686@nixpkgs.nixlore.dev>
References: <15686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15686#issuecomment-1032148699
X-GitHub-Login: MitchellMcKenna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `IgnoreUnknown UseKeychain` didn't work for me, same error. 

I had to use @kidonng's temp fix to update `.git/config` from https://github.com/kidonng)https://github.com/NixOS/nixpkgs/issues/15686#issuecomment-865928923
Which you can do by running `git config core.sshCommand /usr/bin/ssh` as well.
