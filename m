From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Mon, 16 Jul 2018 20:49:54 +0000
Message-ID: <43308.c405377542@nixpkgs.nixlore.dev>
In-Reply-To: <43308@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#issuecomment-405377542
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you're currently using such a config? I'm asking because I really don't know how these options could be useful in the long run. They seem to be something one would run once in a terminal, not every time the service starts.

`addTags` and `removeTags` seem to be tag white and blacklist, which seems to be needed because setting `fetchTags = true` will override your local db with the fetched one? This should be handled at the application level and not by a NixOS module. I suspect that eventually this will be implemented in hydron.

`import` and `importPaths` seem weird, because they only import when the service starts. This should really be either some directory watcher service (in hydron itself optimally), or a systemd timer that runs regularly.

`removeIds` seems really weird and something that should definitely be handled by just running a command. I wouldn't want to rebuild my whole system just to remove an id from my library.

In my opinion, above mentioned options should be removed, they don't really fit into a declarative configuration. Note that users can still have such functionality by customizing the service as described above.

A systemd timer that regularly imports files from specified directories seems fine though, if you want to add that.
