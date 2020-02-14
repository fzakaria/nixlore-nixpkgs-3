From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Fri, 14 Feb 2020 01:04:33 +0000
Message-ID: <78810.c586047794@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-586047794
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In today's force push, I have:

- Removed my attempt to remove Mastodon's `package.json` from Nixpkgs. I'm not sure why it has to be in the package directory instead of using the one in `src`, but it broke one of the `grahamcofborg-eval` tests.  It was an attempt to reduce the amount of data this package adds to Nixpkgs, but it would have only saved 6kb.
- Added a new option `smtp.authenticate`, which if set to false will leave `SMTP_LOGIN` and `SMTP_PASSWORD` unset.
- Fixed some indentation and a typo in the documentation.
- Improved error reporting from `update.sh`.

I believe I've now addressed all the issues which have been brought up here except for the volume of automatically generated Ruby and JS package definitions in `yarn.nix` and `gemset.nix`. Many of the automatically generated definitions added by this package are duplicates of those in other existing packages in Nixpkgs which use `yarn2nix` and/or `bundix`, but I think the duplication problem would be best handled by a separate issue aiming to fix it for all the users of `bundix` and `yarn2nix` at once.
