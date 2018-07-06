From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 8.500.1 -> 8.600.0
Date: Fri, 06 Jul 2018 16:24:44 +0000
Message-ID: <43059.c403082167@nixpkgs.nixlore.dev>
In-Reply-To: <43059@nixpkgs.nixlore.dev>
References: <43059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43059#issuecomment-403082167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43059&attempt_id=b49911b0-1b5d-4bab-8dd1-e22e89f7949a)

Attempted: gnss-sdr

Partial log (click to expand)
```
                 from /build/source/src/core/system_parameters/rtcm.cc:31:
include/boost/date_time/time_duration.hpp:270:30: note: candidate: boost::date_time::subsecond_duration<boost::posix_time::time_duration, 1000>::subsecond_duration(const boost::date_time::subsecond_duration<boost::posix_time::time_duration, 1000>&)
include/boost/date_time/time_duration.hpp:270:30: note:   no known conversion for argument 1 from 'double' to 'const boost::date_time::subsecond_duration<boost::posix_time::time_duration, 1000>&'
include/boost/date_time/time_duration.hpp:270:30: note: candidate: boost::date_time::subsecond_duration<boost::posix_time::time_duration, 1000>::subsecond_duration(boost::date_time::subsecond_duration<boost::posix_time::time_duration, 1000>&&)
include/boost/date_time/time_duration.hpp:270:30: note:   no known conversion for argument 1 from 'double' to 'boost::date_time::subsecond_duration<boost::posix_time::time_duration, 1000>&&'
make[2]: *** [src/core/system_parameters/CMakeFiles/gnss_system_parameters.dir/build.make:375: src/core/system_parameters/CMakeFiles/gnss_system_parameters.dir/rtcm.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2110: src/core/system_parameters/CMakeFiles/gnss_system_parameters.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/rqb4cz0m3x4vwx1w2wqajn9jv4ry546b-gnss-sdr-0.0.9.drv' failed with exit code 2
error: build of '/nix/store/rqb4cz0m3x4vwx1w2wqajn9jv4ry546b-gnss-sdr-0.0.9.drv' failed
```
