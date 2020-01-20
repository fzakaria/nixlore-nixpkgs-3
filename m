From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: add openssh to PATH
Date: Mon, 20 Jan 2020 14:06:41 +0000
Message-ID: <78107.r345330256@nixpkgs.nixlore.dev>
In-Reply-To: <78107@nixpkgs.nixlore.dev>
References: <78107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78107#pullrequestreview-345330256
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

openssh is not a build dependency of morph, thus this change will not fix the issue at hand. We either need to put openssh on morph' runtime PATH, or loosen the dependency check at morph startup (since openssh is really not needed at all for the `morph build`-subcommand.)
