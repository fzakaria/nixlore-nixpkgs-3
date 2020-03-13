From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: force-renewing certificates is unreasonably difficult
Date: Fri, 13 Mar 2020 15:20:21 +0000
Message-ID: <81634.c598775400@nixpkgs.nixlore.dev>
In-Reply-To: <81634@nixpkgs.nixlore.dev>
References: <81634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81634#issuecomment-598775400
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another issue related to this: if you add an `extraDomain` (e.g., you just added a CNAME for the server), the `acme` service doesn't seem to notice the change, and it won't automatically renew as it should.
