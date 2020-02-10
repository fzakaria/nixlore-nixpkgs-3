From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squeezelite updates and refactor
Date: Mon, 10 Feb 2020 21:11:36 +0000
Message-ID: <70637.c584356221@nixpkgs.nixlore.dev>
In-Reply-To: <70637@nixpkgs.nixlore.dev>
References: <70637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70637#issuecomment-584356221
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I've force pushed a rebase (though in truth all I've done is reinstate my changes).

The difference between this commit and the change that @azazel75 made in #76587, is that I've set the `LINKALL` flag so that the `Makefile` does dynamic linking, rather that the default which is dynamic loading of libraries (and thus requires fiddling with the `RPATH`).

The question is which method is preferable?
