From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: validate ssh configs during build
Date: Fri, 24 May 2019 17:47:09 +0000
Message-ID: <58718.c495728301@nixpkgs.nixlore.dev>
In-Reply-To: <58718@nixpkgs.nixlore.dev>
References: <58718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58718#issuecomment-495728301
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 The `apacheHttpd` configuration validation validates the entire environment referenced by the configuration file, not merely syntax. In the case that a program validates environment referenced by a configuration file this approach can't work the way things are because configuration files might reference users that don't exist yet, or files that are on nixops targets but not the nixops host.

It looks like you have confirmed that the ssh configuration validation doesn't actually validate the environment at all, so in this case I'm happy that this PR is good to go :+1:
