From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Thu, 28 Mar 2019 22:18:51 +0000
Message-ID: <57519.c477792052@nixpkgs.nixlore.dev>
In-Reply-To: <57519@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#issuecomment-477792052
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp: See ac64ce994509aaad8c5b55254595a5f989ba24e9:

> Unfortunately, we do have a few limitations as well. The first being
> that DynamicUser doesn't work in conjunction with tmpfs, because it
> already sets up a tmpfs in a different path and simply ignores the one
> we define. We could probably solve this by detecting it and try to
> bind-mount our paths to that different path whenever DynamicUser is
> enabled.

**Edit:** I'll try to make it work right now, but I can't promise anything. If it's too complicated to do we can still lift this restriction later.
