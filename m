From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Mon, 09 Sep 2019 09:51:46 +0000
Message-ID: <53416.r285378231@nixpkgs.nixlore.dev>
In-Reply-To: <53416@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#pullrequestreview-285378231
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi :wave: 

I've reviewed the python modules. I did notice that a few of them were out of date.
If this becomes a long running PR I'm available to merge the modules separately, as the python framework in nixpkgs moves quickly. So we tend to get duplicated expressions over time.

Additionally I noticed that the hashes for those packages are in base64, and we'd like python packages to have base32 hashes. If possible if would be preferred if you could convert the hashes with
```
nix to-base32 $hash

# or
nix-hash --to-base32 --type sha256 $hash
```

Thanks ✨️
