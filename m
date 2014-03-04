From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: provide a default pager for "psql"
Date: Tue, 04 Mar 2014 18:09:49 +0000
Message-ID: <1681.c36655016@nixpkgs.nixlore.dev>
In-Reply-To: <1681@nixpkgs.nixlore.dev>
References: <1681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1681#issuecomment-36655016
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just a matter of closure size (though if you start adding unnecessary dependencies everywhere, it adds up), it's also about preventing unnecessary rebuilds/redownloads. For instance, if every package that uses $PAGER depended on less, then they would all need to be rebuilt if nano changes.
