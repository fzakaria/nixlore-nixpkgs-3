From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pianobar, a command-line Pandora client
Date: Sat, 08 Jun 2013 19:18:35 +0000
Message-ID: <600.c19153923@nixpkgs.nixlore.dev>
In-Reply-To: <600@nixpkgs.nixlore.dev>
References: <600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600#issuecomment-19153923
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Jun 08, 2013 at 12:06:10PM -0700, Evgeny Egorochkin wrote:

> Also, I'd suggest a minor cosmetic fix: makeFlags="PREFIX=$(out)"; instead of
> preBuild = ... You don't really need a preBuild to set the make flags. I know
> there are many packages which set makeFlags via various builder phases, but
> that isn't necessary.

Does that really work? I'd expect $(out) not to expand to the output path unless
in a preBuild phase or so.
