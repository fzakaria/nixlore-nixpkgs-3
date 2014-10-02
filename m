From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide `buildGoPackage` function with $GOPATH setuphook
Date: Thu, 02 Oct 2014 20:04:20 +0000
Message-ID: <1131.c57696579@nixpkgs.nixlore.dev>
In-Reply-To: <1131@nixpkgs.nixlore.dev>
References: <1131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1131#issuecomment-57696579
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman ngrok's Makefile expects that it can spit out some source code in it's source tree, so it's actually easier to just dump all the go package sources into the same store path, rather than just having a GOPATH entry for each and needing to special case the ngrok directory. I figure there will be plenty of other projects that behave similarly, so I think it's easier to just pile everything into the same folder.
