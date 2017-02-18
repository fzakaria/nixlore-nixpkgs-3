From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add a function to filter sources by regular expressions.
Date: Sat, 18 Feb 2017 13:07:52 +0000
Message-ID: <22912.c280844566@nixpkgs.nixlore.dev>
In-Reply-To: <22912@nixpkgs.nixlore.dev>
References: <22912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22912#issuecomment-280844566
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I [mentioned](http://lists.science.uu.nl/pipermail/nix-dev/2017-February/022836.html) on the mailinglist the following implementation might be more efficient:
```nix
{ sourceByRegex = src: regexes: builtins.filterSource (path: type:
      let relPath = lib.removePrefix (toString src + "/") (toString path);
      in builtins.match (concatStringsSep "|" (map (r: "(${r})") regexes)) relPath != null)
    src;
}
```
But I'm not sure so this has to be benchmarked. But we can always do that later.

Regarding tests, I see there's [<nixpkgs/lib/tests/release.nix>](https://github.com/NixOS/nixpkgs/blob/master/lib/tests/release.nix). Maybe you can hook up a test in there?
