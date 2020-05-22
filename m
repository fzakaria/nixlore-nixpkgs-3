From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 22 May 2020 16:39:41 +0000
Message-ID: <76542.c632791694@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-632791694
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos Sorry, I mistakenly assumed `myhostname` would also return the fqdn. Seems it doesn't.
It does support resolving the "localhost" entries, but it's probably fine to keep those in `/etc/hosts` too.

Can you cherry-pick https://github.com/blitz/nixpkgs/commit/efd537c925c468b8e676419a54855d01ee56aebb into this PR (and re-enable the fqdn-specific test)?

That way, we could tinker around with the PR a bit, and easier spot breakages.
