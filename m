From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromBitbucket: url split in two when there is a space in rev
Date: Sat, 04 Oct 2025 17:35:22 +0000
Message-ID: <29733.c3368435781@nixpkgs.nixlore.dev>
In-Reply-To: <29733@nixpkgs.nixlore.dev>
References: <29733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29733#issuecomment-3368435781
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there's no real world case for which this url splitting happens then we shouldn't test for it nor account for it. The other sourceforge fetchers do not account for this either within the revision. 

Git is very permissive on what it allows for tag names (see the article written by GitHub here[^1]), but spaces are not part of it. 

Additionally QMapShack is now using GitHub for hosting and all the tags do not contain special characters nor spaces [^2]. We should just assume that malformed tag/revision names are a bug upstream. 

[^1]: https://docs.github.com/en/enterprise-server@3.17/get-started/using-git/dealing-with-special-characters-in-branch-and-tag-names
[^2]: https://github.com/Maproom/qmapshack/releases
