From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobjectIntrospection: fix darwin build
Date: Wed, 23 Mar 2016 01:42:42 +0000
Message-ID: <14134.c200120811@nixpkgs.nixlore.dev>
In-Reply-To: <14134@nixpkgs.nixlore.dev>
References: <14134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14134#issuecomment-200120811
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Looks like the `CC=cc` wasn't necessary, and was just leftover from my debugging. I reinstated the `--disable-tests` flag to avoid that big rebuild (on non-darwin; darwin still needs the rebuild).
