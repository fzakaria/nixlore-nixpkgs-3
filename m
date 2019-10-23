From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Wed, 23 Oct 2019 12:03:41 +0000
Message-ID: <5071.c545410472@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-545410472
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NilsIrl what's the point of it? No offence, but tbh I neither have much time for it nor am I particularly interested in investigating this any further (I use Chromium instead of Firefox and have XWayland installed -> it doesn't affect me and I cannot easily test it with my current setup).

I can note the following things though (hope this helps):
- I think this discussion deserves a separate issue (we're kinda hijacking this thread)
- I already noted my findings [here](https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-525246206) (XWayland was required but a native Wayland window was created -> I assume it won't work with `xwayland disable`)
- The Wayland support in Firefox is probably experimental ([source](https://github.com/swaywm/sway/commit/9dca18b6f7a4e0ff2234e61a18213af3f0196fff)):
  > Additionally, problems with Firefox are almost certainly Firefox bugs, not sway bugs. Start by submitting your issue to the Firefox bugzilla and come back here only after they confirm otherwise.
- You can e.g. use one of the following methods to determine if a window uses Wayland or XWayland: [Is an application using Xwayland?](https://github.com/swaywm/sway/wiki#is-an-application-using-xwayland) (my assumption is that the Wayland support is not complete yet and some parts still require XWayland)
