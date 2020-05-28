From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Thu, 28 May 2020 15:51:57 +0000
Message-ID: <73795.c635434294@nixpkgs.nixlore.dev>
In-Reply-To: <73795@nixpkgs.nixlore.dev>
References: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795#issuecomment-635434294
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee this is not a change in fontconfig but in our packaging. With 9396f5b8d6f276a2a93b31139598b692434cb656, we explicitly need to link `${fontconfig.out}/etc/fonts/conf.d.bak/50-user.conf` to `/etc/fonts/2.13/conf.d/50-user.conf` to be able to use user configuration.

The main change is that fontconfig will now only use configuration it is sure it is compatible with (or at least user needs to explicitly add it) and fall back to upstream default.

Of course if home-manager relies on `50-user.conf` that will not work. Either home-manager will need to set `FONTCONFIG_FILE` environment variable to point to its own `fonts.conf` (which side steps the system one, potentially without `50-user.conf`) or we need to choose a different approach (not sure what else would work except for giving up and hoping that it does not break too badly – when fontconfig cannot process the configs, it should still fall back to DejaVu).
