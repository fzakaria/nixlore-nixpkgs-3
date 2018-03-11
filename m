From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: couchdb: build fails with erlang issue
Date: Sun, 11 Mar 2018 22:54:14 +0000
Message-ID: <36823.c372157206@nixpkgs.nixlore.dev>
In-Reply-To: <36823@nixpkgs.nixlore.dev>
References: <36823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36823#issuecomment-372157206
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While with a different package I encountered a related issue building an erlang package. However in my case reverting the commit you indicated was not sufficient and I had to revert b3d2a87b532 as well!

There appears to be at least one more instance where a seemingly unrelated package deep down erlang's dependency chain causes strange failures - https://github.com/NixOS/nixpkgs/commit/fced35fa44098be0296d8b42166583bd5e505141#commitcomment-27974860 /cc @the-kenny
