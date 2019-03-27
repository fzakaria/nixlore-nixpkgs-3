From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix futhark build on Darwin
Date: Wed, 27 Mar 2019 21:27:19 +0000
Message-ID: <53523.c477354250@nixpkgs.nixlore.dev>
In-Reply-To: <53523@nixpkgs.nixlore.dev>
References: <53523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53523#issuecomment-477354250
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The line in this PR makes it such that on Darwin it uses the unwrapped Futhark package. The wrapping logic under that line will only be applied on non-Darwin. And I added that logic down there to make compiling work, because it didn't work if it wasn't wrapped properly.
