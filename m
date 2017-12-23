From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.xdebug: fails to build
Date: Sat, 23 Dec 2017 04:27:15 +0000
Message-ID: <24420.c353706274@nixpkgs.nixlore.dev>
In-Reply-To: <24420@nixpkgs.nixlore.dev>
References: <24420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24420#issuecomment-353706274
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not the case anymore, probably fixed in b330329:

```
$ nix-build ~/Projects/nixpkgs/ -A phpPackages.xdebug
these paths will be fetched (0.09 MiB download, 0.29 MiB unpacked):
  /nix/store/i487cs3s49rl0qda5hf74lpy5spq5z9r-php-xdebug-2.5.0
fetching path ‘/nix/store/i487cs3s49rl0qda5hf74lpy5spq5z9r-php-xdebug-2.5.0’...

*** Downloading ‘https://cache.nixos.org/nar/0nlzyhdb1ymqi74v3xx37y0rixf9mrwr7zl2360jlf5h4x0a2q1s.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/i487cs3s49rl0qda5hf74lpy5spq5z9r-php-xdebug-2.5.0’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 96028  100 96028    0     0  96028      0  0:00:01 --:--:--  0:00:01  123k

/nix/store/i487cs3s49rl0qda5hf74lpy5spq5z9r-php-xdebug-2.5.0
```
