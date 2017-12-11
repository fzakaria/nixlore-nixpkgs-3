From: "pierrebeaucamp" <pierrebeaucamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Developing golang in nix. Advise needed
Date: Mon, 11 Dec 2017 20:40:15 +0000
Message-ID: <13670.c350851264@nixpkgs.nixlore.dev>
In-Reply-To: <13670@nixpkgs.nixlore.dev>
References: <13670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13670#issuecomment-350851264
X-GitHub-Login: pierrebeaucamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I can't quite follow you. I'm aware that it is a best practice to have a folder structure like you described. However I thought that Nix would not require it, because it sets `$GOPATH` dynamically.

Moreover, nix already sets `$GOPATH` correctly when building it, so I think this is a genuine bug, not just some disagreement about folder structures. 

In my use case, I want to run nix on our CI system. Building our app is easy enough - `nix-build` does everything we need. But we would also like to run our tests separately, using `nix-shell --command "go test ./..."`, which fails because of this issue.

I'm aware that I can probably add a test phase to my `default.nix`, but it would be so much nicer to use nix-shell for both development and testing.
