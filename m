From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk-2.20: build broken on hydra
Date: Thu, 29 Mar 2018 13:38:43 +0000
Message-ID: <37878.c377237819@nixpkgs.nixlore.dev>
In-Reply-To: <37878@nixpkgs.nixlore.dev>
References: <37878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37878#issuecomment-377237819
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that low parallelism is the problem. `nix build -f . webkitgtk --option cores 4` is building successfully, which is the first time it has worked for me.

> I'm yet to see it succeed when building with a single core.

That's consistent with what I've seen, not having it build successfully a single time (and it has always only used a single core).
