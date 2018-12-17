From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Mon, 17 Dec 2018 18:22:58 +0000
Message-ID: <52439.c447946595@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-447946595
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisection completed. It suggests that the first bad commit is 81caec3568d96edc0a52762705dc0e2dae7e7c8b:
```
commit 81caec3568d96edc0a52762705dc0e2dae7e7c8b (refs/bisect/bad)
Author: Dmitry Vyal <dmitryvyal@gmail.com>
Date:   Sun Sep 2 11:18:35 2018 +0300

    openblas-0.3.1 -> 0.3.3
```
Bisection log:
```
% git bisect log
git bisect start
# good: [873173aa3833487147b3c34c056e121a57791be7] inboxer: 1.1.4 -> 1.1.5 (#47047)
git bisect good 873173aa3833487147b3c34c056e121a57791be7
# bad: [1b769de74c5b7c4708e1a4aa8f46beca58ace5d8] Merge pull request #47716 from r-ryantm/auto-update/visualvm
git bisect bad 1b769de74c5b7c4708e1a4aa8f46beca58ace5d8
# skip: [2b4b7d4ef3bba661fbafbced814a8b39c65ea81a] Merge pull request #47233 from oxij/tree/mass-rebuild-noop-cleanups
git bisect skip 2b4b7d4ef3bba661fbafbced814a8b39c65ea81a
# bad: [56621c016d543f58817e0dc2c6189bf635ae9799] ffmpeg: unbreak build of older versions after #46078
git bisect bad 56621c016d543f58817e0dc2c6189bf635ae9799
# good: [0d91e3b5509bada40a1c83f5a503d294cad81749] mesa: add new required dep on libXrandr
git bisect good 0d91e3b5509bada40a1c83f5a503d294cad81749
# bad: [0ae8ac86510aae6491f49964f0b8af99dc2869e9] Merge pull request #47219 from lheckemann/xcb-1.13
git bisect bad 0ae8ac86510aae6491f49964f0b8af99dc2869e9
# good: [2744f5a3ada448b7d82a954ec71ab18e71583894] [cpan2nix] perlPackages.IOSocketSSL: 2.059 -> 2.060
git bisect good 2744f5a3ada448b7d82a954ec71ab18e71583894
# good: [7cf45d7a3cccb25d0c8b760fdfd3ff8284133f06] [cpan2nix] perlPackages.LogDispatch: 2.67 -> 2.68
git bisect good 7cf45d7a3cccb25d0c8b760fdfd3ff8284133f06
# good: [2e3d8413992e11fc66ed3ee53c2587075cf1f44d] Merge pull request #47106 from volth/cpan2nix-2018-09-21
git bisect good 2e3d8413992e11fc66ed3ee53c2587075cf1f44d
# bad: [81caec3568d96edc0a52762705dc0e2dae7e7c8b] openblas-0.3.1 -> 0.3.3
git bisect bad 81caec3568d96edc0a52762705dc0e2dae7e7c8b
# good: [14673d61ed94bcb9c54d24bacd7b15420d3e3fab] Merge master into staging
git bisect good 14673d61ed94bcb9c54d24bacd7b15420d3e3fab
# first bad commit: [81caec3568d96edc0a52762705dc0e2dae7e7c8b] openblas-0.3.1 -> 0.3.3
```
And I have manually checked that the identified commit segfaults and the one before doesn't.
