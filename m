From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: Disable some flaky tests
Date: Mon, 30 Sep 2019 20:33:52 +0000
Message-ID: <70080.c536739553@nixpkgs.nixlore.dev>
In-Reply-To: <70080@nixpkgs.nixlore.dev>
References: <70080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70080#issuecomment-536739553
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know why #61059 fixed the build on my test machines, but my suspicion is that that there are some missing dependency relationships in the Makefile, resulting in a race condition when parallel building is enabled. Enabling more tests changed the timing slightly, making things happen in the correct order. This is obviously not a reliable fix though.
