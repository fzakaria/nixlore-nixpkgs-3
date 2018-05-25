From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: warn on missing `stateVersion`
Date: Fri, 25 May 2018 12:32:19 +0000
Message-ID: <39447.c392043648@nixpkgs.nixlore.dev>
In-Reply-To: <39447@nixpkgs.nixlore.dev>
References: <39447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39447#issuecomment-392043648
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, we can do that, but I think that's an overkill as it introduces yet another general warning mechanism for a single use case. But if we had more of those, I would be ok with something like that.

As it stands now I'd prefer we go the way I specified above: split `stateVersion` into a bunch of per service options. That way you could migrate your services one by one between releases and we then could do warnings only when the service is enabled with the default warning system.
