From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.sound: Disable sound by default
Date: Thu, 22 Feb 2018 23:42:02 +0000
Message-ID: <35319.c367860944@nixpkgs.nixlore.dev>
In-Reply-To: <35319@nixpkgs.nixlore.dev>
References: <35319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35319#issuecomment-367860944
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, after thinking about this for a while this is IMHO not a good idea. Having more of these cross module dependencies makes the whole module machinery we have in NixOS very confusing and convoluted. X11 itself is not directly bound to sound support in any way to this doesn't make a lot of sense.

If people really want this, @aristidb's suggestions should be implemented though. :+1:
