From: "ariscn" <ariscn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Thu, 24 Sep 2015 20:21:55 +0000
Message-ID: <9215.c143040809@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-143040809
X-GitHub-Login: ariscn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gridaphobe Sure thing. Is there any debugging I should enable?
```
$ nix-env -qas
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/wvxwl86wfbvh2jv879d35f58xhgim7qy.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/30fd8s2v8mawnfqk3y2395jahmz96ivd.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/9pm5kqsjvdwjjpc4db7p23h5kmyya600.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/58cx282ca1y3ds0lnkkkmczwk9giqb53.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/n5zlqsqnfifiq5fsk61ahsq7hgrpw9zg.narinfo’ after 5 seconds...
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/4i7iahwg7xcldx3fc2p8pwd584j9kzsd.narinfo’ after 5 seconds...
<6500 more lines like this>
```
Hm! I let `nix-env` run longer this time than I have previously, and it does eventually complete. After those 6500 errors, it outputs the same number of packages:
```
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/chijns3mb6fp868gsr8vvzxdwvy12x6d.narinfo’ after 5 seconds...
---  3dpong-0.5
---  915resolution-0.5.2
<...>
```
This is a combination of user error and bad UX. If on the first run - where I am literally just following the tutorial docs - `nix-env` spams thousands of download errors, I naturally assumed that things were broken.

So, since OS X is not actually broken (yay!), the new set of questions is:
- Why does `nix-env` consistently generate these timeouts for me on first run? Two different OS X laptops, different networks, repeated tries on different days.
- Can the error output be made less noisy?
