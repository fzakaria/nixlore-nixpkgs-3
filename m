From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.initrd.secrets` is undocumented and appears broken
Date: Sat, 09 Jun 2018 17:14:02 +0000
Message-ID: <41608.c395984835@nixpkgs.nixlore.dev>
In-Reply-To: <41608@nixpkgs.nixlore.dev>
References: <41608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41608#issuecomment-395984835
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Well I run master because I hope I can help stabilize stuff, if only by giving feedback when stuff breaks.

@lopsided98 I was surprised by the straight-up removal of the existing option because ISTM that it's been in an actual release (18.03), and thus ought to see a deprecation period---but I didn't check.

And I should apologize: you're right, I do see that the option is documented; for some reason the manpage for `configuration.nix` doesn't have it listed on my system.  Weird.  With the pointer, at least, it starts to make sense.

Finally, you're correct, I have /boot on the same drive as /, so `copyKernels` isn't automatically turned on, nor have I specifically set it to on.

Just to be clear: I would actually like this to go in, and am willing to play guinea pig on it a bit if that helps (though I'll be slow and laggy to respond, so I might not be the _ideal_ testbed).
