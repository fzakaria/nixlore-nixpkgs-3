From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: seperate weechat-unwrapped from wrapper
Date: Tue, 16 Oct 2018 21:35:20 +0000
Message-ID: <44102.c430409491@nixpkgs.nixlore.dev>
In-Reply-To: <44102@nixpkgs.nixlore.dev>
References: <44102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44102#issuecomment-430409491
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response! It looks like there is a merge conflict.

One opinion I have on wrappers is that we should avoid them unless absolutely necessary. Packages in all-packages.nix should just be plain packages - no configuration should be required. Your PR probably improves the wrapper situation but I am wondering if there is a better way to do it.

Could we just set WEECHAT_EXTRA_LIBDIR to $HOME/.nix-profile/lib/weechat (and maybe add some more search paths if it's allowed)? That would mean you could just install each plugin like you would through nix-env. That seems easier than just wrapping to me.

I'm not a maintainer of weechat or anything, just interested in improving some of our wrapper situations.
