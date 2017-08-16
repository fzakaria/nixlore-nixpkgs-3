From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby gems pull in gcc as runtime dependency
Date: Wed, 16 Aug 2017 19:36:51 +0000
Message-ID: <28283.c322876478@nixpkgs.nixlore.dev>
In-Reply-To: <28283@nixpkgs.nixlore.dev>
References: <28283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28283#issuecomment-322876478
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you can still use the `gem` command in ruby, which is also used by `bundle`, and that needs access to a compiler to build gems. Right now there's no real distinction between a "production" and "development" ruby, but might be worth providing an option for it, since we already have quite a few options to make the closure smaller.
I'll look into this, since it would be really neat for smaller docker images.
