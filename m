From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Sun, 06 Oct 2019 04:55:38 +0000
Message-ID: <68135.c538711977@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-538711977
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit Apologies for jumping in here, but the issue was that conftest was not deterministically fetching it's modules. You can see from the diff calculated above that it appears to be a go sumdb issue. Specifically a new inclusion proof was generated each time the modules were fetched and resolved. This is a new feature introduced in go 1.13. We had a mitigation of leaving conftest at go1.12.

However you got me looking at this a little more closely, and while I need to file a bug with the go team (since you shouldn't get a different inclusion proof each time the module is downloaded), the following commit upgrades conftest to go1.13 and merely disables the sum database. https://github.com/c00w/nixpkgs/commit/2b2778ebc513375ff80770f8509544277a78ccbc @rvolosatovs Any chance I could get you to cherry pick that commit as well?

I think that with that commit (or with leaving conftest at go1.12) this code can be merged safely. This appears to be a super rare corner case (only 1 package), and I think it's not a bug in nix or go+nix, but rather somewhere in the go sum infrastructure and it's interaction with the go binary.
