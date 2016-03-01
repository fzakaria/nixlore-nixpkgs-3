From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby.dev
Date: Tue, 01 Mar 2016 21:12:09 +0000
Message-ID: <13601.c190907543@nixpkgs.nixlore.dev>
In-Reply-To: <13601@nixpkgs.nixlore.dev>
References: <13601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13601#issuecomment-190907543
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe that's the issue. I don't really know how the /nix-support works but it doesn't seem to get added to the environment (even if I add it to the env paths), even restarting the shell doesn't add `$GEM_PATH`.

If I run `irb` and then `p $LOADED_FEATURES` is shows the rubygems that's bundled with ruby.

I'm going to try to install rubygems directly into the ruby derivation to make the environment variable redundant. I don't think that most people want to switch rubygems versions, just get the latest-one.
