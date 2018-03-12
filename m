From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname disappears after starting DHCP
Date: Mon, 12 Mar 2018 22:29:42 +0000
Message-ID: <36878.c372484126@nixpkgs.nixlore.dev>
In-Reply-To: <36878@nixpkgs.nixlore.dev>
References: <36878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36878#issuecomment-372484126
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think this is two or maybe even three issues at once [I'm sphalerite on irc! :) ]:

1. `networking.hostname = "localhost";` being equivalent to `networking.hostname = null;`; AFAIU *only* the latter should result in the hostname being acquired via DHCP
2. X applications breaking on hostname change. I'm guessing this is because of the Xauthority cookie being hostname-specific. I wonder how other distros handle this, if at all.
3. The hostname being set to the empty string via DHCP, maybe this shouldn't happen either?
