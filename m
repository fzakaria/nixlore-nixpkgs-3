From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage2 - replace tmp.mount with tmpfs handling on bootup/activation
Date: Mon, 18 Apr 2016 11:11:47 +0000
Message-ID: <14778.c211333207@nixpkgs.nixlore.dev>
In-Reply-To: <14778@nixpkgs.nixlore.dev>
References: <14778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14778#issuecomment-211333207
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @lethalman that it would be nicer to handle this via `fileSystems`. The `neededForBoot` flag could be set automatically for `/tmp` to cause it to be mounted early (just as we do for `/var`, `/nix` etc.). Preventing `/tmp` from being mounted in a running system could probably be accomplished by dropping the dependency on `tmp.mount` in `basic.target` (I think that should be enough to stop switch-to-configuration starting it).
