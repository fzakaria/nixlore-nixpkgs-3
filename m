From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Fri, 21 Apr 2017 18:19:38 +0000
Message-ID: <24964.c296265786@nixpkgs.nixlore.dev>
In-Reply-To: <24964@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#issuecomment-296265786
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Perhaps it's best to keep the `activate` part as it was, then. Also, I could be wrong, but I thought there was a use case in the context of AMIs that went something like this:

* Create an image with a particular configuration
* When it first boots, the activation script reads some info from the environment, and possibly pulls down a new `configuration.nix`, which it then switches to

That's essentially what one of your old PRs did (which I think I contributed a bit to, IIRC), right? My memory is a little foggy here.

I would think calling `activate` would make it difficult (or impossible) to do such first-boot setup.
