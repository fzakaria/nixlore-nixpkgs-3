From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Wed, 16 Dec 2026 10:01:15 +0000
Message-ID: <598096.c7766661782@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7766661782
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216100115.cYNKPOu_hLxnrROIUUtyh6Hf_LATzrTpN-lK5ArrbJA@z>

Okay, looking at this again, i have a couple notes and further plans.

## Order of preference for crypto libraries

Disclaimer: Not entirely uncontroversial due to various factors and not this one-dimensional. This is more a general rule of thumb, and *will* change in the future.

1. openssl (not entirely unproblematic, but the least horrible that we can properly control downstream)
2. PQ-capable openssl forks, including as a backend for other libraries (libressl, boringssl, aws-lc, rustls)
3. PQ-capable libraries we can maintain in nixpkgs; some are nicer than others, there is plenty of arguing to be done here (age, rage, botan3, lean crypto)
4. non-PQ-capable libraries (mbedtls)
5. gnu stuff (gcrypt, nettle, gpg, gnutls)
6. vendored stuff (ring, rustls with vendor backend; can't maintain in nixpkgs)

Reason for this order is maintainability, including how capable we are pushing updates in nixpkgs. `openssl` is generally the best maintained with the widest adoption. Vendored stuff is painful to update, though if it uses external crypto backends (like rustls using aws-lc) it becomes slightly less problematic. Gnu stuff is generally slow to update upstream and the gpg ecosystem is riddled with footguns, and PQ support is spotty at best. Having one library to maintain (`openssl`) is ultimately easier than having thirty. This does however not mean we need to immediately rip out all the other crypto libraries that are in use in our tree. I see this more as a preference to use when upstreams expose multiple crypto backends of which we need to chose one.

## Migrating consumers of crypto libraries to PQC

This one is ultimately the harder part, and a lot needs to happen.

- We need to [remove all vendored CA certificates](https://github.com/NixOS/nixpkgs/issues/576475) so that we can switch to MTCs globally once they become available
- We need to bump all rust software that has `ring` or `rustls` to a sufficiently new version to support PQC
- We need to check all consumers of crypto libraries
  1. build reverse closure and find consumers (e.g. using [nix-drv-index](https://github.com/NixOS/nixpkgs/issues/576475)
  2. load consumers into a local nix store
  3. `ldd` all binaries to see if they link the crypto library
  4. check ELF symbol/relocation table to find which functions are used
  5. tag functions exposed by the crypto library as PQ/non-PQ/irrelevant
  6. make sure every binary that uses non-PQ functions also has an equivalent PQ code path
- We need to switch infra over to PQC (gradually, after we have the support in packages)
  - For lix there is https://gerrit.lix.systems/c/lix/+/6967 which we need before https://cache.nixos.org does PQ
  - For github ssh, see https://github.com/orgs/community/discussions/214623#discussioncomment-20144230
  - For github TLS, see https://github.com/orgs/community/discussions/214833
  - The [community builders](https://github.com/nix-community/infra/tree/master/modules/nixos/community-builder) need to get PQ ssh support
  - many MANY more things, this'll take a while
- We need to deprecate non-PQ eventually. One idea is `meta.problems` for this.
