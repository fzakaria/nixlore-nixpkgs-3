From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mutable users issue
Date: Thu, 05 Jun 2014 06:10:50 +0000
Message-ID: <2821.c45184161@nixpkgs.nixlore.dev>
In-Reply-To: <2821@nixpkgs.nixlore.dev>
References: <2821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2821#issuecomment-45184161
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When mutableUsers is true, you let the system decide which uids and gids to use, based on the current state of /etc/passwd. And this is indeed a random process, there is no way to get a consistent state if you let the activation decide this at runtime, because it will depend on the order you add new users to configuration.nix.

About first-time activation: Why would there be any meaning in just creating users once and then ignore all future changes to configuration.nix? This would also give you an unpredictional state, since you would have to know when the system was first activated and how the config looked at that time to be able to recreate it.
