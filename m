From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Wed, 25 Mar 2020 00:05:41 +0000
Message-ID: <83119.c603567598@nixpkgs.nixlore.dev>
In-Reply-To: <83119@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#issuecomment-603567598
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how this update process is any worse or more cumbersome -- the manual intervention it suggests is only to do something that wasn't done at all before. If you don't do the manual intervention you'll either not commit the changes to `vim-plugin-names` and it will be the same as before, or you will commit them and they'll be updated eventually though it might escape notice.

If you don't do any manual update you might

- End up with an inconsistent tree (though that's not too bad).
- Forget to add aliases / throw declarations. This breaks users configs in a confusing way.

And the big issue here is that it is very easy to miss that during update, and even easier to miss during review. I'd really like to avoid case (2) in particular.

Apparently nix does read json and TOML (grep the tree for `builtins.from` for examples). So it would be possible to dump a simple alias / deprecation notice dict into a json file and then read it from nix.
