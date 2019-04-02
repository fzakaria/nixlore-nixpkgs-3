From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use a NixOS module for generating the gdk-pixbuf loaders cache.
Date: Tue, 02 Apr 2019 18:51:59 +0000
Message-ID: <42562.c479145451@nixpkgs.nixlore.dev>
In-Reply-To: <42562@nixpkgs.nixlore.dev>
References: <42562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42562#issuecomment-479145451
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. This must be a general problem, surely we have other cases of environment variables leading to architecture-specific libraries (one just needs to look at environment variables in a desktop session, anything that contains PLUGIN is especially suspect), but I guess in many cases architecture mismatch is handled gracefully. In this case GDK really has no way to know the entire cache file is useless, it would only get an error when it tries to load a plugin.

> We might want to filter variables like these from environment.variables unless some option like environment.enableImpureClusterfuck is true.

I don't get your point about filtering, if we don't want it, we don't set it (but reintroduce the bugs that it fixed).
