From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snippetpixie: init at 1.2.2
Date: Wed, 11 Dec 2019 21:02:46 +0000
Message-ID: <75472.c564731399@nixpkgs.nixlore.dev>
In-Reply-To: <75472@nixpkgs.nixlore.dev>
References: <75472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75472#issuecomment-564731399
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @worldofpeace, hopefully I've addressed most of your feedback.

> and this does appear to have scattered several at-spi2-* temporary directories.
> 
> I do have at-spi-bus-launcher running.

Hmm, I don't see all the warnings you see, but I suspect I'm running the build differently...

> Another warning was
> 
> `** (com.github.bytepixie.snippetpixie:19326): WARNING **: 05:53:30.036: Application.vala:821: Could not find desktop file with name: com.github.bytepixie.snippetpixie.desktop`
> 
> This is weird because DesktopAppInfo should work because the docs state...[snip]

I don't get this warning either, the desktop file is created dynamically if missing, for me that's in ~/.config/autostart/.

So I think that's because I've just tested it as per the quick start guide after a `nix-env -f . -iA snippetpixie`, which means it's a local nix profile install rather than read-only system level install?

How do you build/install/test so that I can try and reproduce?
