From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taktuk: init at 3.7.5
Date: Fri, 04 Mar 2016 09:06:19 +0000
Message-ID: <13656.c192193677@nixpkgs.nixlore.dev>
In-Reply-To: <13656@nixpkgs.nixlore.dev>
References: <13656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13656#issuecomment-192193677
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK for the first one:

```
checking for perl... /nix/store/s5hmy8kv1w151a1z4wy57csla3c11jr9-perl-5.20.3/bin/perl
```

but apparently, the Makefile calls the `./taktuk` script which have `/usr/bin/perl` as sheebang which is unavailalble.

To have the build pass I have to add something like

```
  preBuild = ''
    substituteInPlace ./taktuk --replace "/usr/bin/perl" "${perl}/bin/perl"
  '';
```

(I only tested the build with that, not the results)
