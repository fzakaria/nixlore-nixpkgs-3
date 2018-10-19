From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv; update to 1.13.9.5439
Date: Fri, 19 Oct 2018 00:07:37 +0000
Message-ID: <48506.c431203609@nixpkgs.nixlore.dev>
In-Reply-To: <48506@nixpkgs.nixlore.dev>
References: <48506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48506#issuecomment-431203609
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko So, I accidentally dropped your fix for the removed options, was trying to recreate it, and now I understand what you're concerned about.

I don't really understand how the Plex library plugins work, but it looks like the symlinking of the "skeleton directory" was customizable previously via the `dataDir` variable that is now removed. (I can't tell if it actually was customizing the location of the Plex runtime data though.)

Unfortunately, I am less confident that this won't break things if someone was using `dataDir` to change the plex data location, now that I realize this was customizable.

If it was just as simple as redirecting the entire `/var/lib/plex` directory, then I assume we can continue to support an option like that with the new `buildFHSUserEnv`. Let me know if you have suggestions and I can try to implement and test various upgrade/downgrades with my library in a custom `dataDir`.

(Also, if you have a branch with the renamed/removed options, can you repush it? Thanks.)
