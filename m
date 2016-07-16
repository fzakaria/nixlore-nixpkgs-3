From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Owncloudclient build is failing on 16.03
Date: Sat, 16 Jul 2016 22:02:42 +0000
Message-ID: <17016.c233153313@nixpkgs.nixlore.dev>
In-Reply-To: <17016@nixpkgs.nixlore.dev>
References: <17016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17016#issuecomment-233153313
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cc wrapper script could be extended to filter out `-Werror`. In the meantime, one possibility is to specify `NIX_CFLAGS_COMPILE = "-Wno-error=pedantic"` and so on as necessary, or explicitly set the `std` assumed by upstream (as I recall, lots of failures during the GCC5 transition were simply due to the change in the default `std`, which turned previously valid/accepted code into warnings/errors).

That said, depending on the error, we might _want_ the build to fail if upstream is incapable of releasing code that passes their own warning levels ...
