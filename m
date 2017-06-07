From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Wed, 07 Jun 2017 13:00:06 +0000
Message-ID: <25892.c306787155@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-306787155
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if there's a way to do that in one place for all the display managers, considering that (AFAIU) it's the display manager's responsibility to start the X server.

I can't speak for other display managers, but SDDM allows to specify a script to setup the X server. At the moment, I think we use the default script shipped by upstream, but we could easily change that. I don't know what other display managers do, but I expect something similar because each distribution has different requirements for starting the server.

> I suppose that's just another reason not to recommend the setting, preferring instead Monitor sections.

Is there a way to set individual Monitor sections in NixOS? I was not aware of this. If that is so, I would  strongly recommend doing that instead of overriding DPI for the whole server. From the perspective of font rendering, using a DPI that does not match the display is likely to produce really horrible results.
