From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby gems pull in gcc as runtime dependency
Date: Wed, 16 Aug 2017 21:04:54 +0000
Message-ID: <28283.c322898976@nixpkgs.nixlore.dev>
In-Reply-To: <28283@nixpkgs.nixlore.dev>
References: <28283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28283#issuecomment-322898976
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, after trying a few things, it seems like the root issue is that compiled extensions aren't being stripped. Additionally if you depend on `nokogiri` for example, it pulls in python by default, which also depends on `gcc`.
In your case you can try adding the line `dontStrip = false;` to your `gemset.nix` for the gems that have extensions.
For the time being I think there needs to be a flag in bundix that adds those lines to all gems, but I need to make sure that doesn't have negative consequences.

Ideally it'd be a flag in `bundlerEnv` instead, so it's more DRY and easier to use the same `gemset.nix` for production and development.

For an easy test case of building a docker image with nokogiri/libxslt without python and stripped binaries, i got an image size of 28M instead of 105M (compressed). The uncompresed nix directory went from 296M to 102M. So I definitely think this is worth some effort.

@zimbatm any thoughts?
