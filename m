From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome doesn't to build (curls fail)
Date: Sat, 23 Dec 2017 21:48:15 +0000
Message-ID: <27811.c353750050@nixpkgs.nixlore.dev>
In-Reply-To: <27811@nixpkgs.nixlore.dev>
References: <27811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27811#issuecomment-353750050
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed:

```
$ nix-build ~/Projects/nixpkgs/ -A google-chrome
these derivations will be built:
  /nix/store/xbi3ycqac34rxnp6jq6kfmj2yifa7dmb-google-chrome-stable_63.0.3239.108-1_amd64.deb.drv
  /nix/store/342zp8bigjj6wdvfnbql6bkif935g1xy-google-chrome-63.0.3239.108.drv
these paths will be fetched (0.61 MiB download, 2.99 MiB unpacked):
  /nix/store/kzapd4m2h0bmwmbriw7r4y6cjsb731l2-wget-1.19.2
  /nix/store/r99rp4qp58mmk8wvf2kmahq4rc1ibrng-libidn2-2.0.4
fetching path ‘/nix/store/r99rp4qp58mmk8wvf2kmahq4rc1ibrng-libidn2-2.0.4’...
building path(s) ‘/nix/store/b97wn8drkfvfzff8rc6cnj4b1n6qbl3b-google-chrome-stable_63.0.3239.108-1_amd64.deb’
[...]
/nix/store/znsdg901cvx1gxr5lfkccv037vrhwn6a-google-chrome-63.0.3239.108
```
