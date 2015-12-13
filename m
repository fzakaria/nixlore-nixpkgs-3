From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: extracting package information from PyPI (WIP)
Date: Sun, 13 Dec 2015 11:13:46 +0000
Message-ID: <11587.c164247730@nixpkgs.nixlore.dev>
In-Reply-To: <11587@nixpkgs.nixlore.dev>
References: <11587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11587#issuecomment-164247730
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Stage 1

So I wrote a script to extract from PyPI as much relevant data for Nix as possible. The resulting JSON file is large, 156 MB. Included is the `longDescription` which I think we should just remove because it is generally very ugly formatted as well. I would guess we could save at least half the size there. However, build inputs are _not_ included, so keep that in mind.

In my current implementation it takes I think just over half an hour to perform all 71.000 requests. It was my first time using `asyncio`, so I suppose improvements are possible here.

### To do
- Match PyPI licenses with what's available in Nixpkgs `lib.licenses`.
- Create `pypi_curated.nix`.

## Stage 2

Now that we have `pypi_sources.json` it is time to integrate `pypi2nix`. 

### pypi2nix
- pypi2nix needs only a list of package names in a `requirements.txt` to start building. Therefore, what I have in my stage 1 is largely unneeded. Obtaining a list of all packages on PyPI can be done with xmlrpc in a single call.
- `cli.py` goes through three stages:
  1. `wheelhouse.do` to build initial wheels. A local cache is created, and then `nix-build` builds a wheel for each requirement using `pip.nix`. The sources archives are not stored in the Nix store though.
  2. `parse_wheels.do` does the parsing and extracts the relevant data.
  3. `stage3.do` writes a Nix expression
- Files that are not used anymore:
  - `json2wheels.py` attemps to build wheels for each package in a JSON file. It uses `nix-build` for that, thereby caching the source archives and produced wheels. However, it seems it needed a modified `nixpkgs` (`python27.wheels.build`) and has been deprecated in favor of _stage 1_ ? @garbas 
  - `wheels2nix.py`
  - ...

### Nice to have

Patch pip to perform a `nix-build` of the source archive whenever pip needs a source file. That way we don't have to download source archives twice (first time for creating a Nix expression, and a second time to actually build the package in case you want to have it.)
