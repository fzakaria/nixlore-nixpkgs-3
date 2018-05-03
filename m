From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.blank-canvas: 0.6.3 -> 0.6.2
Date: Thu, 03 May 2018 20:40:34 +0000
Message-ID: <39903.c386429605@nixpkgs.nixlore.dev>
In-Reply-To: <39903@nixpkgs.nixlore.dev>
References: <39903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39903#issuecomment-386429605
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite possible. I held back `base-compat-batteries` because `base-compat-0.9.3` is still what's being used in stackage nightlies.

I made a test stack project on LTS-11.7, added `base-compat-0.10.1` to `extra-deps` and added every revdep stackage knew about that was in the LTS snapshot and tried to build:
```
In the dependencies for aeson-1.2.4.0:
    base-compat-0.10.1 from stack configuration does not match >=0.9.1 && <0.10 (latest matching version is 0.9.3)
needed due to z-0.1.0.0 -> aeson-1.2.4.0

In the dependencies for haxr-3000.11.2:
    base-compat-0.10.1 from stack configuration does not match >=0.8 && <0.10 (latest matching version is 0.9.3)
needed due to z-0.1.0.0 -> haxr-3000.11.2

In the dependencies for rest-core-0.39:
    base-compat-0.10.1 from stack configuration does not match >=0.8 && <0.10 (latest matching version is 0.9.3)
needed due to z-0.1.0.0 -> rest-core-0.39

In the dependencies for rest-snap-0.3.0.0:
    base-compat-0.10.1 from stack configuration does not match >=0.8 && <0.10 (latest matching version is 0.9.3)
needed due to z-0.1.0.0 -> rest-snap-0.3.0.0

In the dependencies for rest-types-1.14.1.2:
    base-compat-0.10.1 from stack configuration does not match >=0.8 && <0.10 (latest matching version is 0.9.3)
needed due to z-0.1.0.0 -> rest-types-1.14.1.2

In the dependencies for tdigest-0.1:
    base-compat-0.10.1 from stack configuration does not match >=0.9.1 && <0.10 (latest matching version is 0.9.3)
needed due to z-0.1.0.0 -> tdigest-0.1

In the dependencies for wl-pprint-text-1.1.1.0:
    base-compat-0.10.1 from stack configuration does not match >=0.9 && <0.10 (latest matching version is 0.9.3)
needed due to z-0.1.0.0 -> wl-pprint-text-1.1.1.0
```
So it seems like a decent number of packages haven't fixed their bounds for `base-compat-0.10`. Which way do you want me to take this? Holding back `blank-canvas` or pushing a bunch of other stuff forward?
