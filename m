From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl is broken
Date: Thu, 31 Mar 2016 14:43:51 +0000
Message-ID: <14341.c203970282@nixpkgs.nixlore.dev>
In-Reply-To: <14341@nixpkgs.nixlore.dev>
References: <14341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14341#issuecomment-203970282
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright haha, I just saw that you converted tons of packages and assumed you didn't try running all of them. Sorry :)

With nix-shell, it's working for me as well. So now downloading a youtube video is as simple as

```
nix-shell -p pythonPackages.youtube-dl --run "SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt youtube-dl https://www.youtube.com/watch?v=77OlKRkaixo"
```

:grin: 

Wrapping twice is bad, but why does it even use pypy if it works fine with cpython? It just increases the download size for most people.
