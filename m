From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: changing part of a declarative container restarts the whole container
Date: Wed, 11 Mar 2020 23:59:09 +0000
Message-ID: <82217.c597938333@nixpkgs.nixlore.dev>
In-Reply-To: <82217@nixpkgs.nixlore.dev>
References: <82217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82217#issuecomment-597938333
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was done on purpose in https://github.com/NixOS/nixpkgs/pull/62779 - see the explanation there.

I personally would also prefer a middle ground - if we detect we didn't change any of the host-specific config "around the container", just switch to the new generation in the container - but it's more complicated.

cc @grahamc
