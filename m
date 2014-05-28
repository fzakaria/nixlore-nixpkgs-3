From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchhg gives different results even fixing the tag
Date: Wed, 28 May 2014 08:18:38 +0000
Message-ID: <2781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2781
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to get ocropus 0.7, this expression fails every now and then:

```
  src = fetchhg {
    url = "https://code.google.com/p/ocropus";
    tag = "1ce10312820d";
    sha256 = "06d3pbmxsg214zi74ziyqipb0qxsnwygi62wy608rpwp2dp8wrjb";
  };
```

Different retries give different hashes:

```
output path `/nix/store/lk39iqrpiass0c4m8xbdv3wqb8qb6696-hg-archive' should have r:sha256 hash `1k3zd102jyvpa4xviilcri3knh52pdd8ndq8mx2gda50ixygx0j0', instead has `0fysza63dihg0dbspw350l7khw4ls3x2nxmibnqgalx74d8j0ing'
...
output path `/nix/store/lk39iqrpiass0c4m8xbdv3wqb8qb6696-hg-archive' should have r:sha256 hash `1k3zd102jyvpa4xviilcri3knh52pdd8ndq8mx2gda50ixygx0j0', instead has `1a7x7q55v6kw8sbphjd5qb2q5dbs631zp8y146ndqwr1f01sbv6m'
```

The repository has some '.hgsub' (subrepositories?), and this may be the source of the trouble. I don't know how they work.

On the other hand, nix-fetch-hg gives completely different hashes compared to fetchhg, for the same hash, too. Maybe because even fetchhg is not reproducible, I don't know.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2781
