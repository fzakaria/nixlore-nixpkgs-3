From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Parallel building of haskell projects
Date: Thu, 16 Oct 2014 17:19:30 +0000
Message-ID: <3220.c59397354@nixpkgs.nixlore.dev>
In-Reply-To: <3220@nixpkgs.nixlore.dev>
References: <3220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3220#issuecomment-59397354
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why this was enabled but maybe I misunderstand what it does. As per GHC Trac #4012 , parallel building is known to produce non-determisitic package IDs. Our package ID problems are pretty bad already (yep, I'm stuck in one AGAIN even after deleting extra binary caches and building from master) and this probably makes it even worse.

I think we should revert this until GHC can produce deterministic IDs.
