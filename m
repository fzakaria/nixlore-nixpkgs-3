From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Mon, 26 Aug 2019 14:33:45 +0000
Message-ID: <67392.c524884813@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#issuecomment-524884813
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good! Can you also add some real usages inside NixOS or Nixpkgs? Though I understand it's main purpose is to be used externally (by update bots most likely)

I will convert the code inside of nixpkgs once the naming has stabilized. Most calls to `"${lib.getBin thepackage}/bin/thepackage"` can be simplified to `lib.mainBIn thepackage`.

Once the API is stable I also think that tools like nix-bundle and dockerTools.buildImage can be adapted to work 99% of the time. `nix-bundle nixpkgs.hello` => get a distributable image
