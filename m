From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/systemd: don't install home.conf example
Date: Mon, 04 May 2020 11:29:40 +0000
Message-ID: <85368.c623409207@nixpkgs.nixlore.dev>
In-Reply-To: <85368@nixpkgs.nixlore.dev>
References: <85368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85368#issuecomment-623409207
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the `example` directory and what is in there and what not is something we came up with; not something that is present in systemd's upstream itself. 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix#L238-L240

But yeh  I agree that the `systemd` package should be treated as a "pick n place" source; not a definite source of truth.  E.g. we do not ship `sysusers.d` either because our `user-groups` activation script implements the same behaviour.

I'm personally in favor of not shipping `home.conf` at all as I don't see it solving a particular problem at the moment (`/home` is already created anyway is it?)
