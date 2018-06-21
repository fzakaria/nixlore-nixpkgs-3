From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add crypto options
Date: Thu, 21 Jun 2018 08:21:53 +0000
Message-ID: <41798.c399017999@nixpkgs.nixlore.dev>
In-Reply-To: <41798@nixpkgs.nixlore.dev>
References: <41798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41798#issuecomment-399017999
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> policy

I'm not aware of any official policy, but I usually try to do this:

- things that don't have default values get their options,
- things overridden from their defaults by NixOS get options,
- nothing else gets an option unless it is used in generation from a
  declarative configuration in some way or is hard to specify with `extraConfig`.

> downsides

- Code bloat (KISS!).
- Maintenance of sync of descriptions between the mans of tool(section) and configuration.nix(5).
- Maintenance of default values overridden by the thing.
- Longer configuration.nix(5) manual, longer build system times.

Let me remind you that if you really want those options there in the manual you can define them and generate `extraConfig` from them and `ssh.enable` in _any_ nix file required from your configuration. I.e. you don't need to push those changes into NixOS core to use them. Personally, I do that a lot.
