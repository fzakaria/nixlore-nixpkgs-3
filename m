From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Numerous games crashing on 19.09 exclusively
Date: Fri, 20 Dec 2019 14:34:22 +0000
Message-ID: <75776.c567945162@nixpkgs.nixlore.dev>
In-Reply-To: <75776@nixpkgs.nixlore.dev>
References: <75776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75776#issuecomment-567945162
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> function had to be mkForce

Of course, my bad: I copied the code from the NixOS module and I forgot about priority.

>  It worked! Every game I listed is running fine again on 19.09 with 19.03 channel mesa.

Very nice! So this pinpoints the issue to mesa. You could also try a newer version from the nixos-unstable channel: maybe it has already been fixed. 

I gave a quick look at the mesa [issue tracker](https://gitlab.freedesktop.org/mesa/mesa/issues) but I didn't find anything like this bug. I think you should report it in case it hasn't been fixed yet.
