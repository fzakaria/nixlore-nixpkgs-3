From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Fri, 28 Sep 2018 18:31:13 +0000
Message-ID: <47407.c425526867@nixpkgs.nixlore.dev>
In-Reply-To: <47407@nixpkgs.nixlore.dev>
References: <47407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47407#issuecomment-425526867
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm never mind, I managed to fix it. The issue was that `recurseIntoAttrs` set up the packages as well as the functions `override`, `overrideDerivation` and the `recurseForDerivations` boolean. Removing them fixed the issue.
