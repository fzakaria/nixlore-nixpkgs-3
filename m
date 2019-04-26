From: "faho" <faho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish shell segfaults trying to run script in a NixOS docker
Date: Fri, 26 Apr 2019 18:11:51 +0000
Message-ID: <59357.c487150960@nixpkgs.nixlore.dev>
In-Reply-To: <59357@nixpkgs.nixlore.dev>
References: <59357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59357#issuecomment-487150960
X-GitHub-Login: faho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The fact that it segfaults sounds liker a fish bug to me

@matthewbauer: The important part is that there's an infinite recursion here, which is bogus and needs to be removed.

How fish handles this form of infinite recursion is a secondary issue - even if it just errored, it would still be a bug in the nix package to have it in the first place.
