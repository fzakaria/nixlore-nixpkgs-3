From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: Revive the haproxy user and group
Date: Sat, 29 Feb 2020 16:08:49 +0000
Message-ID: <80904.c592960667@nixpkgs.nixlore.dev>
In-Reply-To: <80904@nixpkgs.nixlore.dev>
References: <80904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80904#issuecomment-592960667
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I believe the suggested way of doing so is to place the sensitive data under the `/var/lib/${DynamicUser}` directory and setting `StateDirectoryMode` to something adequately restrictive. `RuntimeDirectory` might be better than `StateDirectory`, depending on the situation.

I have tested this technique with a `DynamicUser` service combined with the `nixops` `deployment.keys` mechanism with initial success. After seeing a great talk on `nixops` by @talyz I'm inclined to believe this might work out well for him. I'd love to hear some more opinions, though.

@peterhoeg I assume you mean something like `vault`? That sounds like an even **better** solution!
