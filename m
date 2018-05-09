From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Wed, 09 May 2018 19:50:28 +0000
Message-ID: <33219.c387855002@nixpkgs.nixlore.dev>
In-Reply-To: <33219@nixpkgs.nixlore.dev>
References: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219#issuecomment-387855002
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Sorry for the super long delay but could you explain a bit further about what you mean by "the problem with such a fix would be that non-interactive non-login uses of zsh (like non-interactive ssh, cron, at, etc) would break"?

From my understanding I can see how it would break a script that assumes that Zsh will reset some environment variables but I'm inclined to say that such a script is erroneous and that it should make the assumption explicit by setting the variables itself. Otherwise the script is likely to break on a different platform with a different system Zsh setup. But again I'm not experienced with Zsh so I'll try to avoid making too grandiose claims.
