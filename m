From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: darwin compatibility
Date: Thu, 06 Oct 2016 00:38:47 +0000
Message-ID: <19261.c251838567@nixpkgs.nixlore.dev>
In-Reply-To: <19261@nixpkgs.nixlore.dev>
References: <19261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19261#issuecomment-251838567
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion. What I suggested requires a separate change to the `opencv3` package. I'd like to get this current PR merged before opening that one, but you can try it out: here is the [definition](https://gist.github.com/acowley/97c528c8bf60ef561c968666c8230781) I'll PR after this one to see if there are objections.

EDIT: Oh, perhaps I am misunderstanding: you are saying that `nix-build --no-out-link '<nixpkgs>' -A opencv3` fails for you? Something to look out for is the end of the `cmakeConfigurePhase` where it shows paths for things it will build against. Make sure it's not picking up a non-nixpkgs Python installation.
