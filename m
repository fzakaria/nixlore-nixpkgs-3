From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: use curl with blocking resolver
Date: Thu, 07 Jun 2018 12:33:57 +0000
Message-ID: <41619.c395403997@nixpkgs.nixlore.dev>
In-Reply-To: <41619@nixpkgs.nixlore.dev>
References: <41619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41619#issuecomment-395403997
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, and I agree we should leave curl using default resolver (threaded) for most users.

I haven't played with Nix when using blocking resolver-- does Nix work well with it, esp. since we use a single thread to drive downloads it'd be good to check things don't end up excessively serial or something.

FWIW 7.59 had threaded resolver enabled by default as well (we used it), so I'm not sure if anyone's tried the blocking resolver? Looks like threaded was enabled by default ~7.55 bouncing through commit history.

(Thanks for putting together these fixes, we certainly need to do **something** about this)
