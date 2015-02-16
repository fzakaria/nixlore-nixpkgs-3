From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add io.js
Date: Mon, 16 Feb 2015 18:17:32 +0000
Message-ID: <6234.c74551133@nixpkgs.nixlore.dev>
In-Reply-To: <6234@nixpkgs.nixlore.dev>
References: <6234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6234#issuecomment-74551133
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the previous error was about `iojsPackages.npm` failing to be built, it works well on my side… `nix-build ~/nixpkgs -A iojsPackages.npm` completes successfully and I have a properly working npm result, interpreted against io.js binary.

---

BTW I see that `nix-env -i iojs` takes the nightly version, like `nix-env -i nodejs` takes the unstable version by default… is it desired? Technically, I guess this is because unstable/nightly is declared after the stable package in `all-packages.nix`, and have the same derivation name, right?
