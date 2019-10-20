From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add missing Plover deps
Date: Sun, 20 Oct 2019 16:27:03 +0000
Message-ID: <71335.c544267790@nixpkgs.nixlore.dev>
In-Reply-To: <71335@nixpkgs.nixlore.dev>
References: <71335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71335#issuecomment-544267790
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> DisplayConnectionError: Can't connect to display ":0": No protocol specified
> ```

I wrote [a little Perl script to check if there were any environment variables that affected it](https://gist.github.com/edef1c/4dda02dbb9e7973700b7eb6e4c47f5de). I could reproduce this by running it with `rm -rf /tmp/home && mkdir /tmp/home && env -i DISPLAY=:0 HOME=/tmp/home result/bin/plover`, but not if I added `cp ~/.Xauthority /tmp/home` into the mix. I'm not sure how to reproduce this on anything remotely resembling a normal system.
