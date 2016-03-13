From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Sun, 13 Mar 2016 16:17:39 +0000
Message-ID: <13890.c195989113@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-195989113
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My point is that I don't understand what fix would be enabled by having an `origArgs` argument that wouldn't be better served by having the entire attribute set just be `origArgs` with an extra `__toString` that does the final composition/derivation call. In the latter case, we can add or change attributes and the change will be automatically picked up by the result.
