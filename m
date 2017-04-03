From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo broken on 17.03
Date: Mon, 03 Apr 2017 07:52:46 +0000
Message-ID: <24541.c291072302@nixpkgs.nixlore.dev>
In-Reply-To: <24541@nixpkgs.nixlore.dev>
References: <24541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24541#issuecomment-291072302
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see that `pharo-launcher` is working in nixpkgs `15.09` but failing with `(Segmentation fault)` message on `master`. So I am running a `git bisect` to identify which commit introduced the segmentation fault. Could be a specific new version of some library, for example?
```shell
cat > pharo-nix-bisect.sh <<EOF
#!/usr/bin/env bash
nix-env -j 10 -f . -iA pkgs.pharo-launcher || exit 125
timeout --preserve-status 20 pharo-launcher | grep '(Segmentation fault)'
status=$?
if [ "$status" == 0 ]; then
    echo "SEGFAULT"
    exit 1
else
    echo "OK"
    exit 0
fi
EOF
chmod +x pharo-nix-bisect.sh

git bisect start master 15.09
git bisect run ./pharo-nix-bisect.sh
```
Seems like git-bisect+nixpkgs is a match made in heaven, since every single change to every single dependency can be automatically searched for the breakage in logarithmic time, but in practice it is running very slowly with a lot of local compilation.

Perhaps Hydra binary cache has already flushed the 15.09 era and I should have manually looked for another starting point? Oh well I will leave it to run in the background and not worry too much about the constant factors for now.
