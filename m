From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Wed, 12 Sep 2018 08:57:25 +0000
Message-ID: <45960.c420568184@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-420568184
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>If the header move affects many packages, we might consider compatibility symlinks in our libuv package.

Or maybe a wrapper package — less rebuilds, more explicit record-keeping.

That would require what, looking at the failing packages, selecting the ones with libuv dependencies, grepping log for uv-errno then letting a human do the final triage?
