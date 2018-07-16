From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Mon, 16 Jul 2018 22:19:53 +0000
Message-ID: <43308.c405399315@nixpkgs.nixlore.dev>
In-Reply-To: <43308@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#issuecomment-405399315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>They seem to be something one would run once in a terminal, not every time the service starts.

I know, and it's something I would like to fix upstream, but unfortunately because hydron doesn't check for new or changed images, so it needs to check every start via import, or perhaps like you suggest, on a timer so it doesn't slow down the boot process.

`addTags` and `removeTags` I can probably remove without a problem. `fetchTags` just fetches tags for images their hash from gelbooru. fetching tags should be done after every (re)import.

>directory watcher service

As I mentioned, that's an upstream issue and I'll remove the periodic imports once it is. For now, let's go with a systemd timer.

>`removeIDs` seems really weird...

Good point, thanks for the tip. I'll remove it.
