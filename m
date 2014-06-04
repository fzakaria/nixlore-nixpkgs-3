From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Wed, 04 Jun 2014 23:47:08 +0000
Message-ID: <2821.c45166377@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45166377
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 2, what does "get immutability" mean, exactly?

For 3, the current implementation ensures immutability by overwriting any changes to /etc/passwd and /etc/group on each system activation (basically each boot and each run of nixos-rebuild). In this way, we are guaranteed to get a predictable system state, with the same uids and guids after each activation.

For your suggestion, there is no predictable system state and therefore no way to prevent mutation of uids/gids between activations, or between system incarnations.

There is one way of getting around having to specify uid/gid, by letting the uid/gid be the hash of the user name, for example. This is just another way of specifying uid/gid though. And there is the problem of hash collisions.
