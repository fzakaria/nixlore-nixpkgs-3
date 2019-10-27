From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredwg: init at 0.10.1
Date: Sun, 27 Oct 2019 19:10:50 +0000
Message-ID: <71864.c546724175@nixpkgs.nixlore.dev>
In-Reply-To: <71864@nixpkgs.nixlore.dev>
References: <71864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71864#issuecomment-546724175
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i believe ncurses is already in the python3 closure, so your closure size won't really get hurt if you include it.

```
$ nix-store -q --tree /nix/store/zdh16dcvjw99ybam59zd2ijb6bx138j0-python3-3.7.5 | grep ncurses
+---/nix/store/iaf6ky905iflcnf0m17rpsh0d24j6vqw-ncurses-6.1-20190112
|   +---/nix/store/iaf6ky905iflcnf0m17rpsh0d24j6vqw-ncurses-6.1-20190112 [...]
|   +---/nix/store/iaf6ky905iflcnf0m17rpsh0d24j6vqw-ncurses-6.1-20190112 [...]
```
