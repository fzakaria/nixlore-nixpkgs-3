From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/hardened: Do not limit user namespaces if Nix's sandbox builds are enabled
Date: Thu, 11 Oct 2018 22:55:27 +0000
Message-ID: <48207.c429148272@nixpkgs.nixlore.dev>
In-Reply-To: <48207@nixpkgs.nixlore.dev>
References: <48207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48207#issuecomment-429148272
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, regarding the first point, I guess printing an error pointing the user to either disable sandbox builds or re-enable userns would be sort-of acceptable. Except I'm pretty sure the sandbox builds are the default now, so then a vanilla config in which you only enable the hardened profile errors out... Which is not good user experience IMO.

I'm thinking, what about keeping the "if sandbox = true then userns stays enabled" but _then_ also print a warning (instead of an error) telling the user to disable sandbox or manually lower the userns limit? This way a build is not stopped, and the user still gets notified that the combination of these two options is probably not what they want.

I type all that because I haven't the slightest idea what you mean in your second message, so I don't really know if there's a better solution there :(
