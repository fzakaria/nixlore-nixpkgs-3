From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: wrap manually
Date: Sun, 11 Aug 2019 16:40:48 +0000
Message-ID: <66483.r273471133@nixpkgs.nixlore.dev>
In-Reply-To: <66483@nixpkgs.nixlore.dev>
References: <66483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66483#pullrequestreview-273471133
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM (although not super familiar with Qt application packaging)
binaries seem to work
leaf package

I did notice that some of the applications don't get passed the right executable name (but the wrapped name), although this doesn't affect how they work:
```
[nix-shell:/home/jon/.cache/nix-review/pr-66483]$ ./results/calibre/bin/web2disk
Usage: .web2disk-wrapped URL

Where URL is for example https://google.com

Whenever you pass arguments to .web2disk-wrapped that have spaces in them, enclose the arguments in quotation marks. For example: "/some path/with spaces"

Options:
  --version             show program's version number and exit
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
