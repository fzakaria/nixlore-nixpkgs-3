From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: allow routes to overlap with other routes
Date: Fri, 24 Jan 2020 12:36:18 +0000
Message-ID: <66689.c578113789@nixpkgs.nixlore.dev>
In-Reply-To: <66689@nixpkgs.nixlore.dev>
References: <66689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66689#issuecomment-578113789
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a different routing table seems to be the way to go here. It's also what wg-quick does, and should allow cleaner removal/adding. However, it is quite a different change than what is proposed in the PR. The question is now, do we merge the change in the PR as an intertim solution or do we leave it as it is until we have a better solution?
