From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start (incompatible Qt version)
Date: Tue, 24 Oct 2017 07:44:30 +0000
Message-ID: <30540.c338903434@nixpkgs.nixlore.dev>
In-Reply-To: <30540@nixpkgs.nixlore.dev>
References: <30540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30540#issuecomment-338903434
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, so I straced it and saw that there was one place where the old Qt version was mentioned, and it had to do with the user profiles (so I assume applications installed per-user via nix-env). So then, `nix-env -u` did the trick.
