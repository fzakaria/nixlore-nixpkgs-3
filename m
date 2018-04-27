From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.17.11 -> 3.18.3
Date: Fri, 27 Apr 2018 22:55:52 +0000
Message-ID: <39625.c385113989@nixpkgs.nixlore.dev>
In-Reply-To: <39625@nixpkgs.nixlore.dev>
References: <39625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39625#issuecomment-385113989
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

```console
$ nix-review pr 39625
...
these derivations will be built:
  /nix/store/vq381g9yb9baizlv36lbz8rqjg70yw31-hplip-3.18.4-plugin.run.drv
  /nix/store/0s67dwzvigpcrf5m1c1j1600cnilvzm3-hplip-3.18.4.drv
building '/nix/store/vq381g9yb9baizlv36lbz8rqjg70yw31-hplip-3.18.4-plugin.run.drv'...
trying https://www.openprinting.org/download/printdriver/auxfiles/HP/plugins/hplip-3.18.4-plugin.run
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download hplip-3.18.4-plugin.run from any mirror
builder for '/nix/store/vq381g9yb9baizlv36lbz8rqjg70yw31-hplip-3.18.4-plugin.run.drv' failed with exit code 1
cannot build derivation '/nix/store/0s67dwzvigpcrf5m1c1j1600cnilvzm3-hplip-3.18.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0s67dwzvigpcrf5m1c1j1600cnilvzm3-hplip-3.18.4.drv' failed
The invocation of 'nix-shell --no-out-link --keep-going --max-jobs 4 --option build-use-sandbox true --run true -p hplipWithPlugin_3_16_11 -p hplip -p hplipWithPlugin' failed
```
