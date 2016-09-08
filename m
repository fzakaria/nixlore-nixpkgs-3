From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: make libxml2 (XAR support) optional
Date: Thu, 08 Sep 2016 14:52:40 +0000
Message-ID: <17834.c245623993@nixpkgs.nixlore.dev>
In-Reply-To: <17834@nixpkgs.nixlore.dev>
References: <17834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17834#issuecomment-245623993
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR, the closure size of libarchive drops from 30 MiB to 29 MiB. libxml2 seems used a lot in nixpkgs, perhaps you already have it in your system closure?

I think making XAR support optional is OK, but I'd prefer if support was enabled by default (currently the PR disables it). I don't know about the XAR format, but I prefer a little "bloat" over encountering software that has been crippled by packagers and I have to rebuild to make things work :-)
