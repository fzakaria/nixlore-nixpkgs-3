From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS base images seem awfully big
Date: Mon, 05 Jan 2015 09:57:34 +0000
Message-ID: <5581.c68687560@nixpkgs.nixlore.dev>
In-Reply-To: <5581@nixpkgs.nixlore.dev>
References: <5581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5581#issuecomment-68687560
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, multiple outputs will reduce closure sizes a lot. For instance, it will allow us to get rid of most of GCC in the ISO. 

In the meantime, I notice that the linux-dev output is present in the ISO, which should not be the case. Getting rid of it would save 38 MB.

+1 on removing vim, it doesn't sound like something that should be included in a minimal CD. We have nano after all :-)
