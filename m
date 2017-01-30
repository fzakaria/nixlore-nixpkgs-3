From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 18:47:05 +0000
Message-ID: <22284.c276152605@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276152605
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, looks like discussion moved on while I was writing that.

NixOS will always need `XDG_DATA_DIRS` as outlined above, and our addition of `/run/opengl-driver{,32}` to it is reasonable. I don't see what hacking the compile flags to the vulkan loader buys us there. What we have here works and is idiomatic.

This is getting increasingly offtopic (this PR does not change any behavior!), but note also that vulkan-loader searches `/etc` by default for a reason; hardware drivers on other distros (e.g. the proprietary nVidia driver) do sometimes put their ICDs there. This isn't relevant to NixOS but is harmless and is unlikely to be removed upstream.
