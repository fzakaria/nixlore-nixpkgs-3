From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vagrant error when adding images since 1.8.4
Date: Mon, 08 Aug 2016 15:22:08 +0000
Message-ID: <17300.c238271626@nixpkgs.nixlore.dev>
In-Reply-To: <17300@nixpkgs.nixlore.dev>
References: <17300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17300#issuecomment-238271626
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, that is ugly! Haha

I think we've arrived at the conclusion then that the libarchive `bsdtar` is fine when used alone, and it's fine when used as a symlink (in `/nix/store/...-vagrant/opt/vagrant/embedded/bin/bsdtar`) from the shell, but when vagrant uses it in a Ruby subprocess we get an error.

My workaround was just to downgrade my nix-channel to 16.03, use Vagrant 1.8.1 to download and unpack the box, and then switch back to nixos-unstable.
