From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Thu, 27 Jun 2019 20:56:00 +0000
Message-ID: <55413.c506507935@nixpkgs.nixlore.dev>
In-Reply-To: <55413@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#issuecomment-506507935
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I didn't ask for it, I only mentioned the RFC and said that I wouldn't be comfortable with merging a module with so many options.

And it's not like the RFC does something totally new. NixOS modules have always been implemented how it makes the most sense, and sometimes that has been such a `types.attrs` approach for the config. I should probably add this in the RFC, but after a quick search, some examples are `programs.chromium.extraOpts`, `programs.spacefm.settings`, `services.activemq.javaProperties`, and many more. (Search for "attribute set" in `man configuration.nix`)

In any case, and this is such a nice thing about the RFC, more options can always be added in a backwards-compatible way later. Not so if I would've merged this module with 50 options.
