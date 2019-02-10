From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Suggestion] State of the Erlang ecosystem in NixOS
Date: Sun, 10 Feb 2019 17:16:18 +0000
Message-ID: <53834.c462152530@nixpkgs.nixlore.dev>
In-Reply-To: <53834@nixpkgs.nixlore.dev>
References: <53834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53834#issuecomment-462152530
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we have the name of the lib and the version, I think we can just shell out to `nix-prefetch-url` and parse the output to recieve the required sha. I haven't quite gotten to the point of pulling in deps yet, but that is the path I plan on taking. I saw the same approach taken in the [carnix](https://github.com/tazjin/carnix/blob/master/src/prefetch.rs#L155) tool (rust's cargo2nix tool).

If that doesn't work, I will dig through what you have started there.
