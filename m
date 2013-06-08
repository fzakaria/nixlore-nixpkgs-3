From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pianobar, a command-line Pandora client
Date: Sat, 08 Jun 2013 19:06:09 +0000
Message-ID: <600.c19153723@nixpkgs.nixlore.dev>
In-Reply-To: <600@nixpkgs.nixlore.dev>
References: <600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600#issuecomment-19153723
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK in russia you are expressly allowed by law to reverse-engineer for the purposes of compatibility and interoperability. So they may or may not like the client, but taking action against it is quite another matter. Also, if we are talking about TOS, it's realy the user's responsibility to figure whether/which pieces of TOS apply to them in their specific case.

@bencahill I think it makes sense to add license = stdenv.lib.licenses.unfree; This prevents Hydra from building and distributing this code. Building on the user side takes seconds. This would shield people against unintentional and unwanted exposure to some stupid law which might exist in their jurisdiction.

Also, I'd suggest a minor cosmetic fix: makeFlags="PREFIX=$(out)"; instead of preBuild = ... You don't really need a preBuild to set the make flags. I know there are many packages which set makeFlags via various builder phases, but that isn't necessary.
