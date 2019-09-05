From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: Add system.copySystemConfiguration = true
Date: Thu, 05 Sep 2019 00:12:31 +0000
Message-ID: <67475.c528141363@nixpkgs.nixlore.dev>
In-Reply-To: <67475@nixpkgs.nixlore.dev>
References: <67475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67475#issuecomment-528141363
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler I think we *should* protect users from themselves! Users (including me) do stupid things, and unless we have protective measures against this, bad stuff happens too easily. A good example is how `rm` received the `--no-preserve-root` flag.

While people can rollback, that doesn't allow recovering a Nix config. And while people can use version control, many do not, I presume many aren't even familiar with git.

The "false sense of security" argument is a good reason though, people with only a single `configuration.nix` might become accustomed to being able to recover it, but once they split it into multiple files they could get surprised that the others haven't been backed up the same way.

So I think a `system.copySystemConfigurationDir = ./.` would be a good way to solve this.
