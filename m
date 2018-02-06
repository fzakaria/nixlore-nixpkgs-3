From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squashfuse: init at 0.1.101
Date: Tue, 06 Feb 2018 18:19:40 +0000
Message-ID: <34663.r94444307@nixpkgs.nixlore.dev>
In-Reply-To: <34663@nixpkgs.nixlore.dev>
References: <34663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34663#pullrequestreview-94444307
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Instead of playing with `null` everywhere, just import all possible libraries (which won’t get used if they are not needed, nix is lazy) and a list of which compression algorithms should be supported.

Then assign each supported algorithm string to its package and when actually setting `configureFlags`, map everything over the list of strings and use the `compressionAlgorithm` map to construct the flag string (erroring out, if a given string is not supported).

Please comment if the code is not clear. I have written it from the top of my head and not actually evaluated.
