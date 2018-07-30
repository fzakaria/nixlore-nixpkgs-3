From: "b333z" <b333z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Mon, 30 Jul 2018 11:21:13 +0000
Message-ID: <41189.c408830649@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-408830649
X-GitHub-Login: b333z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrote a bash script to patch the ext with a view to get a better understanding of how nixos hangs together.

Was hoping to get it to a derivation but times short, so here's the script in case anyone's up for a workaround (excuse sledgehammer rpath): 

https://gist.github.com/b333z/5fb902161685c5141bbc91b39a152831#file-vsls

So you'd install the extension, run the script, still get the missing deps vscode notification on launch but seems ok after hitting cancel on that...

(would need to be re-ran each time ext updates...)

(updated: needed to patch more exe's as broken debugging)
(updated: needed openssl.out since nixos upgrade)
