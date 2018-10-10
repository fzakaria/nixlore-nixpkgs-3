From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 4.4.4 -> 5.3.0
Date: Wed, 10 Oct 2018 05:12:08 +0000
Message-ID: <35213.c428440143@nixpkgs.nixlore.dev>
In-Reply-To: <35213@nixpkgs.nixlore.dev>
References: <35213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35213#issuecomment-428440143
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that should be fixed now. For some reason, I had added `-llapack` build flag and `liblapack` as a build dependency. These weren't compatible with openblas, which contains its own lapack anyway, so I just removed lapack as it had been before. As far as I can tell, this should be working now. Any other comments, @ttuegel?
