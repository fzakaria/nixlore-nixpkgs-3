From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installed terminfo does not load correctly when logging in to a zsh user over ssh
Date: Wed, 25 Jan 2017 00:02:09 +0000
Message-ID: <19785.c274979047@nixpkgs.nixlore.dev>
In-Reply-To: <19785@nixpkgs.nixlore.dev>
References: <19785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19785#issuecomment-274979047
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus https://github.com/NixOS/nixpkgs/commit/2cfe735d1aa9179561c200486fba285f967ff10b should bring in your zsh change.  Is that expected to fix it?

I can test it next time I rebase on master, if nobody else has already.

I have to be honest that I don't really understand why the zsh change would fix it.  Are the system environment variables (including `profileRelativeEnvVars`) passed to the default shell with a shell script, triggering that terminal reset in zsh?
