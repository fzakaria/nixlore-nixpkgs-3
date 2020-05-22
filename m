From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 22 May 2020 17:37:15 +0000
Message-ID: <76542.c632822883@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-632822883
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli

> Can you cherry-pick blitz@efd537c into this PR (and re-enable the fqdn-specific test)?

Done

> @primeos Sorry, I mistakenly assumed myhostname would also return the fqdn. Seems it doesn't.
It does support resolving the "localhost" entries, but it's probably fine to keep those in /etc/hosts too.

I'm also sorry, I was pretty angry (not at you but this PR cost me multiple hours to research and test and this topic is IMO pretty annoying to deal with as every distribution does it's own thing and there isn't good documentation for this) and replied a bit too "soon".

I decided to look into `nss-myhostname` and it does seem like the cleanest solution but unfortunately I don't think it's really feasible and this approach has better chances at succeeding. I added my findings about `nss-myhostname` in the PR description ("Future improvements:") as well as one potential drawback of my approach (conflict with DNS- I'm not sure if / how many users rely on this).
