From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bloop: 1.2.5 -> 1.3.2
Date: Sat, 15 Jun 2019 10:19:22 +0000
Message-ID: <62812.c502354330@nixpkgs.nixlore.dev>
In-Reply-To: <62812@nixpkgs.nixlore.dev>
References: <62812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62812#issuecomment-502354330
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a few changes. That should prevent both problems from happening again.

As the client has its own derivation it will not appear in the bin directory of the final derivation (only the wrapper will appear), so it should avoid the confusion.

As both the client and the zsh completion have their own derivation, they will have to be rebuilt on version changes and the cache should not be hit.

Please let me know, if there is a better/simpler way to do this.
