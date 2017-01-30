From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: 1.0.26.0 -> 1.0.39.1
Date: Mon, 30 Jan 2017 18:55:59 +0000
Message-ID: <22284.c276155092@nixpkgs.nixlore.dev>
In-Reply-To: <22284@nixpkgs.nixlore.dev>
References: <22284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22284#issuecomment-276155092
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith Thanks for spending your time to write an elaborate response!

First, I agree that following XDG spec is a Good Thing and should be followed as close as possible. I also agree that `EXTRASYSCONFDIR` is a hack and can be done better (it's just that it has the least amount of effort needed). Finally, I don't have any more issues with maintenance burdens of this patch and agree that it seems a nice idea overall.

Still, I think that hardcoding `/run/opengl-driver{,32}` as a default path can improve usability -- in the same way we don't use `LIBVA_DRIVERS_PATH`, `DRI_DRIVERS_PATH` and other variables even though we can instead of patching corresponding libraries. It's a good thing that programs work without environment variables, and keeping that property is worth it IMO. `XDG_DATA_DIRS` and XDG spec is somewhat different on this -- it's used by multitude of libraries/programs in their own ways and we don't want to patch them all. This path, on the other hand, can be added to the loader and expected to propagate to nearly all uses.

You are completely right that I've started an offtopic discussion and I'm sorry about that. Let's stop discussing it here; I'm going to make a PR which adds `/run/opengl-driver{,32}` to the list of default search paths (in more elaborate way than changing `EXTRASYSCONFDIR`) later as part of some other improvements and we can continue that conversation.
