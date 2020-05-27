From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 27 May 2020 14:14:13 +0000
Message-ID: <73795.c634689151@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-634689151
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps versioned user configuration should also be a thing? Though I'm sure this won't be an issue for the vast majority of users.

We could probablly do that but since we are ignoring user config outside of NixOS, it will probably be fine.

> Just to summarize and make sure I understand: configuration files will now only be searched for in and then `${fontconfig.out}/etc/fonts/conf.d`, which are symlinked into `/etc/fonts/${version}`, correct? Why do they need to be symlinked anyway?

The `fonts.conf` now includes `/etc/fonts/${version}/conf.d` (where the NixOS module puts it own overrides) and also `${fontconfig.out}/etc/fonts/conf.d` with the upstream defaults. IIRC fontconfig cares about the filename, not location so both directories will be processed at the same time.

We are no longer symlinking the `conf.d` to `/etc/fonts/${version}` since we include them from `fonts.conf`.

The main difference that we now always use the same `fonts.conf`, instead of falling back to unversioned global one that would include unversioned `conf.d`. 
> I don't quite understand why the 2.10 fontconfig cache was ever necessary, and I feel like it shouldn't be necessary any longer; though perhaps the version should be bumped to 2.12?

Maybe for Steam? No idea either, I would just scrap the “support” parts from the module but we can do that later so that we do not extend the scope of this PR even more.

> I feel like it would make sense at this point for the package to generate and maintain its own cache instead of doing it in the module.

IMHO the module for generating cache is useful since it allows us to rebuild the cache when system configuration changes. I prefer declarative methods like this to imperative hooks.
