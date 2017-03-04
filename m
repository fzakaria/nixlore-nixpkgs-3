From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gplates: use boost 160
Date: Sat, 04 Mar 2017 22:24:53 +0000
Message-ID: <23489.c284189163@nixpkgs.nixlore.dev>
In-Reply-To: <23489@nixpkgs.nixlore.dev>
References: <23489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23489#issuecomment-284189163
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing for me.
```
/tmp/nix-build-gplates-2.0.0.drv-0/gplates-2.0.0/src/property-values/ProxiedRasterResolver.cc:119:1:   required from here
include/boost/optional/detail/optional_reference_spec.hpp:83:8: error: 'const GPlatesGui::Mipmapper<GPlatesPropertyValues::RawRasterImpl<signed char, GPlatesPropertyValues::RawRasterDataPolicies::WithData, GPlatesPropertyValues::RawRasterStatisticsPolicies::WithStatistics, GPlatesPropertyValues::RawRasterNoDataValuePolicies::WithNoDataValue>, void>* boost::optional<const GPlatesGui::Mipmapper<GPlatesPropertyValues::RawRasterImpl<signed char, GPlatesPropertyValues::RawRasterDataPolicies::WithData, GPlatesPropertyValues::RawRasterStatisticsPolicies::WithStatistics, GPlatesPropertyValues::RawRasterNoDataValuePolicies::WithNoDataValue>, void>&>::ptr_' is private
include/boost/optional/detail/optional_reference_spec.hpp:97:82: error: within thiscontext
make[2]: *** [src/property-values/CMakeFiles/property-values.dir/build.make:1215: src/property-values/CMakeFiles/property-values.dir/ProxiedRasterResolver.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1007: src/property-values/CMakeFiles/property-values.dir/all] Error 2
make: *** [Makefile:128: all] Error 2
builder for ‘/nix/store/cxfgmg9aw6bmdzv4dx7q06s1b6g6dns8-gplates-2.0.0.drv’ failed with exit code 2
error: build of ‘/nix/store/cxfgmg9aw6bmdzv4dx7q06s1b6g6dns8-gplates-2.0.0.drv’ failed
```
