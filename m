From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Feature/no more haskell libs
Date: Wed, 18 Jul 2018 09:27:28 +0000
Message-ID: <43713.c405869608@nixpkgs.nixlore.dev>
In-Reply-To: <43713@nixpkgs.nixlore.dev>
References: <43713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43713#issuecomment-405869608
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My favorite solutions are (in order of preference):

1. Remove everything but build tools from `buildInputs` in the Haskell builder.
2. Revoke the changes that caused the duplication of flags.
3. Turn on StrictDeps to mitigate the duplication of flags.

And those options are not mutually exclusive, i.e. we might conveivable want to do all three of those.
