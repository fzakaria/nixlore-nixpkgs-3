From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Mon, 14 Apr 2014 13:56:07 +0000
Message-ID: <445.c40367836@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-40367836
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should turn off PGO by default without good profiling information verifying that there's no significant loss in performance. Users who absolutely need deterministic builds can of course use a non-profiled version.
