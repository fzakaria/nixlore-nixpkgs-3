From: "jglukasik" <jglukasik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm2pgsql: 0.96.0 -> 1.0.0
Date: Tue, 01 Oct 2019 00:46:02 +0000
Message-ID: <69716.c536809674@nixpkgs.nixlore.dev>
In-Reply-To: <69716@nixpkgs.nixlore.dev>
References: <69716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69716#issuecomment-536809674
X-GitHub-Login: jglukasik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64
- [x] executables tested on x86_64
- [ ] all depending packages build

##### Possible improvements

`meta.maintainers` is not set. I volunteer myself to be the maintainer for this package, if a committer can make that change for me.

##### Comments

I was successfully able to import a small regional OSM file to a local postgres+postgis database with the binary build with this expression.

Output for the curious:
```
[nix-shell:~/osm]$ nix-build -A osm2pgsql /home/jgl/repos/nixpkgs
/nix/store/cq1xgnb2qkiq59lw22i4cddg9861svbn-osm2pgsql-1.0.0
 
[nix-shell:~/osm]$ uname -m
x86_64

[nix-shell:~/osm]$ /nix/store/cq1xgnb2qkiq59lw22i4cddg9861svbn-osm2pgsql-1.0.0/bin/osm2pgsql norcal-latest.osm.pbf
osm2pgsql version 1.0.0 (64 bit id space)

Allocating memory for dense node cache
Allocating dense node cache in one big chunk
Allocating memory for sparse node cache
Sharing dense sparse
Node-cache: cache=800MB, maxblocks=12800*65536, allocation method=3                                                 
Using built-in tag processing pipeline
Using projection SRS 3857 (Spherical Mercator)
Setting up table: planet_osm_point
Setting up table: planet_osm_line
Setting up table: planet_osm_polygon
Setting up table: planet_osm_roads

Reading in file: norcal-latest.osm.pbf
Using PBF parser.
Processing: Node(44597k 4955.3k/s) Way(3799k 42.21k/s) Relation(35680 5097.14/s)  parse time: 106s                  
Node stats: total(44597370), max(6791378270) in 9s
Way stats: total(3799172), max(724147018) in 90s
Relation stats: total(37432), max(10032569) in 7s
node cache: stored: 44597370(100.00%), storage efficiency: 54.43% (dense blocks: 2194, sparse nodes: 31981377), hit r
ate: 100.00%
Sorting data and creating indexes for planet_osm_line
Sorting data and creating indexes for planet_osm_roads
Sorting data and creating indexes for planet_osm_point
Sorting data and creating indexes for planet_osm_polygon
Copying planet_osm_roads to cluster by geometry finished
Creating geometry index on planet_osm_roads
Copying planet_osm_point to cluster by geometry finished
Creating geometry index on planet_osm_point
Creating indexes on planet_osm_roads finished
All indexes on planet_osm_roads created in 7s
Completed planet_osm_roads
Creating indexes on planet_osm_point finished
All indexes on planet_osm_point created in 39s
Completed planet_osm_point
Copying planet_osm_line to cluster by geometry finished
Creating geometry index on planet_osm_line
Copying planet_osm_polygon to cluster by geometry finished
Creating geometry index on planet_osm_polygon
Creating indexes on planet_osm_line finished
All indexes on planet_osm_line created in 121s
Completed planet_osm_line
Creating indexes on planet_osm_polygon finished
All indexes on planet_osm_polygon created in 154s
Completed planet_osm_polygon
 
Osm2pgsql took 261s overall

```
