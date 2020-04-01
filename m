From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Wed, 01 Apr 2020 21:39:29 +0000
Message-ID: <78810.c607503375@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-607503375
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently Ruby gems can be unpublished? I can't download `sidekiq-unique-jobs-6.0.18.gem` anymore, but putting a `6.0.19` in the URL works.

Mastodon upstream has a fix for this, so I added their patch to `source.nix` and updated `gemset.nix`, by manual edits to automatically generated files, which means this change will be overwritten when `update.sh` is run for the next version of Mastodon, which is fine because it will no longer be needed.
