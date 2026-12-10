From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.1
Date: Thu, 10 Dec 2026 12:35:56 +0000
Message-ID: <411219.c7586225288@nixpkgs.nixlore.dev>
In-Reply-To: <411219@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#issuecomment-7586225288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210123556.FyYLjTcFRNfy_5NzcJKjSkL8tRVThmTFAP9gx-ghnDA@z>

> @SuperSandro2000 @qweered So, I’m a little unsure which direction to take here. Sharing a generic.nix between the two separate by-name directories triggers NPV-123. [The documented multi-version approach](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions) is to colocate both versions and expose them through all-packages.nix, but that seems to conflict with the preference to move away from all-packages.nix.
> 
> What should we prefer then? The documented multi-version approach, or should I keep both packages in by-name and implement mongoc_2 overriding mongoc attrs?

the structure in the mangoc directory would look like

package.nix generic.nix 2.nix

where package.nix is 1 and uses generic.nix and 2.nix is added from top-level/all-packages.nix
