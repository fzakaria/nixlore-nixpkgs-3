From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchFromBitbucket` should strip .hg_archival.txt files before hashing
Date: Tue, 29 Dec 2015 14:19:33 +0000
Message-ID: <12012.c167799054@nixpkgs.nixlore.dev>
In-Reply-To: <12012@nixpkgs.nixlore.dev>
References: <12012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12012#issuecomment-167799054
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich I don't think the modified timestamp is honest, since we saw it change in the past couple of days. From what I can gather, `changessincelatesttag` is telling you that there have been a few changes in the repo since the most recent tag. And crucially, even if the repo contents for a given hash are completely unchanged, if someone adds another tag, that seems like it would change.
