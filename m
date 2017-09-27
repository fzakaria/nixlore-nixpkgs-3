From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spamassassin: sa-learn command does not work
Date: Wed, 27 Sep 2017 12:31:05 +0000
Message-ID: <29414.c332505290@nixpkgs.nixlore.dev>
In-Reply-To: <29414@nixpkgs.nixlore.dev>
References: <29414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29414#issuecomment-332505290
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixos is about purity and the way i modified the spamassassin module is to make it pure. now you are asking to be less pure.

I am sorry, but this is just not accurate. You modified the spamassassin module in a way that *broke* essential commands like `sa-learn` and I am asking for those broken commands to be fixed. "Purity" is great, but it's worthless if the resulting configuration doesn't work.

The `createImpureEnvironmentSymlink` option your patch adds suggests that having that symlink is kind-of optional, i.e. you can enable or disable that depending on your personal preference, but it really isn't optional because `sa-learn` does not work at all without that symlink. Therefore, that symlink should not be optional. The alternative is to fix `sa-learn`. That's a good solution, too, but it happens to be more involved than just adding the symlink.
