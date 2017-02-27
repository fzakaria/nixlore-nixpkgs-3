From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Mon, 27 Feb 2017 06:39:56 +0000
Message-ID: <18315.c282640254@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-282640254
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley I believe you could do that with `nix-instantiate '<nixpkgs>' -A meta-env` where `meta-env` is a `buildEnv` with all of the environments you want to build, but not install. I do that for my `stack-env`, which is never installed in my environment, but I like to have it ready to go on a moment's notice.

I guess you just want to run `nixos-rebuild switch` or whatever and not have to worry about the extra step? (I'm on a Mac, so for me, that's not an option.)
