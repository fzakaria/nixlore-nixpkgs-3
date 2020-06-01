From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundix does not work: "Could not find 'bundler'"
Date: Mon, 01 Jun 2020 11:45:55 +0000
Message-ID: <68089.c636809708@nixpkgs.nixlore.dev>
In-Reply-To: <68089@nixpkgs.nixlore.dev>
References: <68089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68089#issuecomment-636809708
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "workaround" is to use `bundix` and `bundler` from the same nixpkgs version.

When it complains about old version, just re-generate the `Gemfile.lock` by running `bundle lock` which will then change the `BUNDLED WITH` to the matching one. You can also just delete the version, or change it manually to the version you need.

I'm not sure what we can do on our side to make this more clear... This is mostly an annoying habit of bundler and we cannot circumvent that without patching its `Gemfile.lock` generation directly.

So bundler upgrades in nixpkgs remain annoying, but are neccesary.
