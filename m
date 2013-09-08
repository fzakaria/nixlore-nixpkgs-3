From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Sun, 08 Sep 2013 17:30:19 +0000
Message-ID: <792.c24025162@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-24025162
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(for reference, since we discussed this a bit more on IRC)
To my mind, making a new python module available to IPython would ideally be done by configuring it via nix in the same way that Firefox plugins are enabled, that's what I meant by the "plugins pattern" ... so indeed, wrapped programs.

Since we already have the facility to easily create a generically useful development environment with myEnvFun, that seems like the simpler and less surprising option to me i.e. you should be able to use myEnvFun for Node.js, Ruby, Erlang etc. rather than introducing further (in this case nix-specific) environment variables for each.

From my perspective myEnvFun is a great improvement over using virtualenv and zc.buildout, so I don't see it as an extra burden for new users to learn or an inconvenience at all. It's one of the first things I tell python developers about nix, so I understand that we're looking at it from very different angles.

You pointed out on IRC that we already set a number of environment variables in /etc/profile e.g. ALSA_PLUGIN_DIRS, GST_PLUGIN_PATH (I hadn't noticed these before) so what you're suggesting is very much along the same lines, maybe there's a good reason to support both approaches.
