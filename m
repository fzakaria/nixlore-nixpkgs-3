From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Fri, 18 Oct 2019 23:51:08 +0000
Message-ID: <60788.c544012436@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-544012436
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately I found it very hard to find information on the mastodon configuration variables, and I couldn't figure out how to use a unix socket for postgresql yet.
> This prevents me from completing the database.createLocally implementation because we can not automatically create a user with a password.

`nixos/tests/mastodon/webserver.nix` uses postgresql with a socket.  I'm yet not convinced the configuration in that test is correct, but it gets the web server running.  I've resorted to searching the Mastodon source code to figure out what its configuration variables do.
