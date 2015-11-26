From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Thu, 26 Nov 2015 16:01:02 +0000
Message-ID: <7701.c159948638@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-159948638
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `$out` is the "default prefix", while other outputs are additional/optional in the configure flags? Which is basically `--datadir` or something else custom.

About `.dev`, ok that's about choice I guess. Avoids symlinks and hence possible collisions. It can be a tad confusing as you say, because `buildInputs` is enough to pull libs, but `${foo.dev}/lib/` won't exist. But it looks like a nice approach.

Did I understand it correctly?
