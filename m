From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd.timers: automatically convert string to list
Date: Sat, 22 Oct 2016 16:25:24 +0000
Message-ID: <19668.c255538040@nixpkgs.nixlore.dev>
In-Reply-To: <19668@nixpkgs.nixlore.dev>
References: <19668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19668#issuecomment-255538040
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` nix
apply = v: if isList v then v else (throwDeprecationWarning [ v ]);
```

and move to `type = listOf [ str ];` with next release.
