From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libiconv-osx is borken on macOS 10.12 Sierra
Date: Thu, 29 Sep 2016 06:37:24 +0000
Message-ID: <18461.c250382781@nixpkgs.nixlore.dev>
In-Reply-To: <18461@nixpkgs.nixlore.dev>
References: <18461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18461#issuecomment-250382781
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my local fork, I ended up hacking @kirelagin's stub fix back into the `libiconv` recipe and that is allowing me to make progress in my build (though now I'm running into other issues). Until someone more knowledgeable can look into why `libiconv` in staging is missing the locale and UTF-8 symbols, I suggest we put that hack back in. Anything that tries to use them (e.g., Haskell doctests) won't build in staging as-is.
