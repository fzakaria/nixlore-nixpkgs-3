From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sstp client.
Date: Fri, 30 Jan 2015 10:18:17 +0000
Message-ID: <6064.c72180539@nixpkgs.nixlore.dev>
In-Reply-To: <6064@nixpkgs.nixlore.dev>
References: <6064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6064#issuecomment-72180539
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO the current solution in `preConfigure` is just fine. Since the script is guaranteed to be interpreted by `bash`, one could even use the shorter

```
configureFlags+=" --with-pppd-plugin-dir=$out/lib/pppd"
```

version, but that's a matter of taste.
