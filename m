From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't set background to black if ~/.background-image not present
Date: Mon, 27 Jan 2020 13:00:33 +0000
Message-ID: <78346.c578735815@nixpkgs.nixlore.dev>
In-Reply-To: <78346@nixpkgs.nixlore.dev>
References: <78346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78346#issuecomment-578735815
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil unfortunately not, I switched to Sway and don't have my previous SDDM + i3 configuration anymore (I could create a new test setup of course, but since you've already tested it with SDDM + i3 it shouldn't add any value / give different results).

I also assume that i3 started resetting the root window in the meantime, like @jtojnar mentioned, which sounds like a good idea in general.

And I agree that defaulting to a black background was just another hack / incomplete solution. However, I'm also not sure if `extraSessionCommands` is really the right place to configure the background (IIRC these commands are executed before the WM). In general I also don't like the extra logic for `~/.background-image` in general (IIRC undocumented, not very flexible, hardcoded path, etc), but that's another discussion.

Anyway, I don't have any objections and this PR LGTM (it might still cause a few regressions that result in something similar to https://github.com/NixOS/nixpkgs/pull/25101, but a black background is also not always optimal).
