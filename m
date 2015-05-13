From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce hydra errors
Date: Wed, 13 May 2015 13:55:10 +0000
Message-ID: <7830.c101670680@nixpkgs.nixlore.dev>
In-Reply-To: <7830@nixpkgs.nixlore.dev>
References: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830#issuecomment-101670680
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But an assert is different from a general evaluation error, and that code path only ignores asserts. Can't we treat assertions in packages as preconditions and let hydra assume that a package whose precondition isn't met is just not built?
