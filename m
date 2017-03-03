From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java packages: Use callPackages
Date: Fri, 03 Mar 2017 01:36:41 +0000
Message-ID: <23271.c283839062@nixpkgs.nixlore.dev>
In-Reply-To: <23271@nixpkgs.nixlore.dev>
References: <23271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23271#issuecomment-283839062
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about the following interface:
```
{ fetchMaven }:
let
    artifactId = "commons-cli";
    groupId = "commons-cli";

in {
  commonsCli_1_0 = buildFetchMavenPackage rec {
    version = "1.0";
    inherit artifactId groupId;
    pom.sha512 = 1pm5ba95viabcgpjhsqw21iwis9ajn8hwpyc6rzs9frr5k62hs7lj8darxmmp21hf14mxrs37a8swayhagq6i6g8js4nl4r8mmwjlvp;
    jar.sha512 = 0ybdbpfzadkncwcmnzkscbp2fhmcsqmpy60qppz7s8hs00hgqy64jr4qpdyz5bj0l4bc434vn0pv4gzxzi7y1lhh7b2rk4zv1mgs3ff;
  };
  commonsCli_1_2 = buildFetchMavenPackage rec {
    version = "1.2";
    inherit artifactId groupId;
    pom.sha512 = 3lrjnrkq0vq1mjp1z6zbi6x0x45hj20yvs74aqnpzayd0prwv22hyfyadgrj343is54s6m2p5mx2kpziqz9wcih5hmwg5f80ni8mxp7;
    jar.sha512 = 2mdzpng0cybpnw5dw1q4dmpn2i89zhg13m8xjv8pdbn5q28zsf8m3m7w0y8irbjyplwrfdrxipkxxvnz5f61bxi4s85hnm0sc84d3qb;
  };
}
``` 
`jar` and `pom` should be created as multiple outputs.
