From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetworkManager: fix openconnect for console tools
Date: Tue, 30 May 2017 06:32:13 +0000
Message-ID: <26212.c304786889@nixpkgs.nixlore.dev>
In-Reply-To: <26212@nixpkgs.nixlore.dev>
References: <26212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26212#issuecomment-304786889
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps openconnect is such a small dependency(?) that it doesn't matter, but I think for optional dependencies it may be better to do a $PATH lookup.

I assume the problem with the upstream approach is that the lookup is hardcoded to typical FHS paths, whereas we'd like it if it used acutal $PATH environment variable lookup.
