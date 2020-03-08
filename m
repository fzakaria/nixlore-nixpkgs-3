From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Sun, 08 Mar 2020 22:56:15 +0000
Message-ID: <78810.c596262861@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-596262861
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to use the update.sh script to get a newer mastodon version, but I get this error when trying to build mastodon 3.1.2:

this seems to be due to a bump in the webpacker version used by mastodon.. possibly [this commit](https://github.com/rails/webpacker/commit/bbd0bce0dc761a34237ae831c20cc3bcfb0c0a14) in webpacker?

reading the source code of webpacker, [this seems to suggest](https://github.com/rails/webpacker/blob/master/lib/tasks/webpacker/compile.rake) that `assets:precompile` is functionally equivalent to `webpacker:compile` preceded by `webpacker:yarn_install`. maybe we should call `webpacker:compile` instead?

edit: tried this with the instance i just migrated from docker, it seems to work!
