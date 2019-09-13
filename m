From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valum: 0.3.15 -> 0.3.16
Date: Fri, 13 Sep 2019 07:18:28 +0000
Message-ID: <68623.rc324062660@nixpkgs.nixlore.dev>
In-Reply-To: <68623.patch.41f25ab57589@nixpkgs.nixlore.dev>
References: <68623@nixpkgs.nixlore.dev> <68623.patch.41f25ab57589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68623#discussion_r324062660
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/valum/default.nix b/pkgs/development/web/valum/default.nix
> @@ -3,13 +3,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "valum-framework";
>      repo = "valum";
>      rev = "v${version}";
> -    sha256 = "1wk23aq5lxsqns58s4g9jrwx6wrk7k9hq9rg8jcs42rxn2pckaxw";
> +    sha256 = "15lnk91gykm60rv31x3r1swp2bhzl3gwp12mf39smzi4bmf7h38f";
>    };

I would add mutliple outputs to clean up what gets place in the outpaths
```suggestion
  outputs = [ "out" "dev" "doc" ];
```
original:
```
$ tree ./results/valum/
./results/valum/
├── lib
│   ├── libvalum-0.3.so
│   ├── libvsgi-0.3.so
│   ├── pkgconfig
│   │   ├── valum-0.3.pc
│   │   └── vsgi-0.3.pc
│   └── vsgi-0.3
│       └── servers
│           ├── libvsgi-cgi.so
│           ├── libvsgi-fastcgi.so
│           ├── libvsgi-http.so
│           ├── libvsgi-mock.so
│           └── libvsgi-scgi.so
└── share
    └── doc
        └── valum-0.3
            └── api
...
10 directories, 462 files
```

after:
```
$ tree ./result
./result
└── lib
    ├── libvalum-0.3.so
    ├── libvsgi-0.3.so
    └── vsgi-0.3
        └── servers
            ├── libvsgi-cgi.so
            ├── libvsgi-fastcgi.so
            ├── libvsgi-http.so
            ├── libvsgi-mock.so
            └── libvsgi-scgi.so

3 directories, 7 files
```
saves a bit on the closure size:
```
[nix-shell:/home/jon/.cache/nix-review/pr-68623]$ nix path-info -Sh ./results/valum
/nix/store/av7kwpqz06p1ha5a50xb2j6gawx7hxin-valum-0.3.16          50.2M
[nix-shell:/home/jon/.cache/nix-review/pr-68623]$ nix path-info -Sh ./result
/nix/store/sm5fhchwwwxljv7z8fsfng4sn848098a-valum-0.3.16          48.3M
[nix-shell:/home/jon/.cache/nix-review/pr-68623]$ nix path-info -Sh ./result-dev
/nix/store/difq7pyy2k30bnmii3z07dgwr0f1013k-valum-0.3.16-dev      48.3M
[nix-shell:/home/jon/.cache/nix-review/pr-68623]$ nix path-info -Sh ./result-doc
/nix/store/8r44dqnndhjiz1pnmylv9mh61z786fw7-valum-0.3.16-doc       1.8M
```
