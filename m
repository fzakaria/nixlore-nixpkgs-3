From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchzip and friends: Set "name" to "source" by default"
Date: Mon, 30 Oct 2017 22:34:22 +0000
Message-ID: <31004.c340605130@nixpkgs.nixlore.dev>
In-Reply-To: <31004@nixpkgs.nixlore.dev>
References: <31004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31004#issuecomment-340605130
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar The value of `sha256` in `fetchurl` and all other fetch functions depends on `name` (which by default is computed from the URL). So if you change the `name`, you have to recompute`sha256`, or nix-build will exit with e.g.
```
output path _/nix/store/arsizl1pa5ch8d6wgh49x8vvbfb9qyz1-source_ has r:sha256 hash _03wd1qvkrj50fjszb2apzdkc8d5bpfbbi9pajl0vbrlzzmmi3jlq_ when _0636absdfjx8ybglwydmqxwfwmqz1c4b9s5mhxlgm4ci18lw3hms_ was expected
```

That commit changed names of all fetch derivations without updating their hashes.
