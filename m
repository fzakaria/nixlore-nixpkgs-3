From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: init at 0.1.0
Date: Tue, 19 Feb 2019 22:43:28 +0000
Message-ID: <53878.c465341727@nixpkgs.nixlore.dev>
In-Reply-To: <53878@nixpkgs.nixlore.dev>
References: <53878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53878#issuecomment-465341727
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will just ignore the existing `sha256`. It will always do this, except when you explicitly supply the hash, or when it can be almost certain that the hash is in fact correct (you have installed something with that hash produced by the version updated derivation, i.e. nothing changed, so no need to refetch). An example of it ignoring the hash in all other cases is already in the examples:

A package with verbose output:
```
$ nix-prefetch hello --verbose 
The package hello-2.10 will be fetched as follows:
> fetchurl {
>   sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
>   url = "mirror://gnu/hello/hello-2.10.tar.gz";
> }

The following URLs will be fetched as part of the source:
mirror://gnu/hello/hello-2.10.tar.gz

trying http://ftpmirror.gnu.org/hello/hello-2.10.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  708k  100  708k    0     0  1498k      0 --:--:-- --:--:-- --:--:-- 1498k

0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i
```

It is redownloading it, because outside the exceptions I just gave, its normally impossible for me to know whether a hash is correct except from recalculating it.
