From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Cabal Flags Being Ignored?
Date: Wed, 17 Jan 2018 17:51:45 +0000
Message-ID: <33926.c358386604@nixpkgs.nixlore.dev>
In-Reply-To: <33926@nixpkgs.nixlore.dev>
References: <33926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33926#issuecomment-358386604
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin comments

copumpkin> no
5:34 PM optionals takes a list and returns a list
5:34 PM which means that you're not passing it what it expects, and it'll do weird stuff if we get stricter about types
5:34 PM plus shouldn't it be buildInputs?
5:34 PM lib.optional will take a single value and wrap it in a list or return an empty list
5:35 PM lib.optionals takes a list and return it or return an empty list
