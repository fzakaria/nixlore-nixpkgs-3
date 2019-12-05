From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: Fix startup
Date: Thu, 05 Dec 2019 21:30:40 +0000
Message-ID: <74852.c562327105@nixpkgs.nixlore.dev>
In-Reply-To: <74852@nixpkgs.nixlore.dev>
References: <74852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74852#issuecomment-562327105
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the change of SystemCallFilter which is included here does fix the problem most people will have.
I am running into additional problems because I was using AmbientCapabilities to allow gitea to bind to port 22, and I can not make it work with these new settings (with and without this fix).

But this PR would definitely improve the situation and fix it for most people.
