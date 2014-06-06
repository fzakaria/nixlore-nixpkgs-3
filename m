From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Include xclip in the PATH for pass
Date: Fri, 06 Jun 2014 10:49:06 +0000
Message-ID: <2840.c45324411@nixpkgs.nixlore.dev>
In-Reply-To: <2840@nixpkgs.nixlore.dev>
References: <2840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2840#issuecomment-45324411
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good point.  I can even see myself wanting `pass` on a headless machine.

Can we put `xclip` behind a configuration flag so it's only pulled in if requested?  (This is a question about how Nix handles conditional dependencies.)  `pass` tries to be clever about calling `xclip` securely, so `pass ARGS | xclip` isn't as good.  And showing the password in the terminal is obviously insecure in public.
