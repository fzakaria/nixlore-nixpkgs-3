From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Thu, 15 Oct 2020 07:49:58 +0000
Message-ID: <35464.c708968597@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-708968597
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I did a little bit of research and figured that yes, in the past it was possible to use gnupg without an agent but starting with 2.0 is mandatory. See [here](https://dev.gnupg.org/T2858#92654) for an explanation.

What's happening here is that `gpg` check if an agent is already running; if not it spawns a new one, which proceeds to check if pinetry is available but fails because it can't find the binary on NixOS. The solution is to either let NixOS manage the agent or start the agent manually.
