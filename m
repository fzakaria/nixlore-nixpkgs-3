From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Sat, 30 Dec 2017 01:38:00 +0000
Message-ID: <33132.c354520563@nixpkgs.nixlore.dev>
In-Reply-To: <33132@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#issuecomment-354520563
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko I fixed most of the things you commented, and add 2 more plugins (which bring in some good features, like recording or sending fixed numbers).

I would like to separate the plugins, but it is expected they are compiled via `make allplugins` in the `plugins` folder. Did not have time to check out if that is really necessary.

I'm using `fetchgit` for all, because some of them need to pull submodules. I thought it might help to create an attrset loop later. Btw I could need some help on this topic. We just need to put the plugin sources in the `$src/plugins/` folder.

I put everything in `$out/share/vcvrack` and create a link to `$out/bin` if that is ok. I did not understand the other comment of yours, sorry :(

Hope you are satisfied. (my nick on freenode is `palo` btw, if you want to chat, but I'm in NewZealand so I have a different time zone :D )
