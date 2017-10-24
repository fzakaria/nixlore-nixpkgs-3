From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-httpd: 2.4.28 -> 2.4.29
Date: Tue, 24 Oct 2017 15:08:40 +0000
Message-ID: <30731.c339023332@nixpkgs.nixlore.dev>
In-Reply-To: <30731@nixpkgs.nixlore.dev>
References: <30731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30731#issuecomment-339023332
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like the errror comes from this line: https://metacpan.org/source/SHAY/Apache-Test-1.40/lib/Apache/TestServer.pm#L383. I've reproduced the error by running `nix-shell -p gzip --run "nix-env -f https://github.com/NixOS/nixpkgs/archive/master.tar.gz -iA perlPackages.libapreq2"` from within a docker container. The error looks like it is unable to spin up a test server or something. I think this issue may have been lurking in master and not necessarily related to the bump to 2.4.29. I am going to see about a patch or something.
