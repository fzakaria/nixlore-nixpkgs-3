From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 27 May 2020 13:38:07 +0000
Message-ID: <73795.c634667072@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634667072
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only problematic part is the optional removal of the user config (hmm, so this is why it is not listed in fonts.conf):

This explains a lot of my font configuration issues, hah.

> We would need to remove it in the package (or move it to `$out/etc/fonts/conf.defaults`) and import it in the module when needed. Of course this would disable user config on non-NixOS but we might say it is a good thing.

Perhaps versioned user configuration should also be a thing? Though I'm sure this won't be an issue for the vast majority of users.

Just to summarize and make sure I understand: configuration files will now only be searched for in and then `${fontconfig}/etc/fonts/conf.d`, which are symlinked into `/etc/fonts/${version}`, correct? Why do they need to be symlinked anyway?

I don't quite understand why the 2.10 fontconfig cache was ever necessary, and I feel like it shouldn't be necessary any longer; though perhaps the version should be bumped to 2.12? I feel like it would make sense at this point for the package to generate and maintain its own cache instead of doing it in the module.
