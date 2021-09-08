From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boost 1.70 cmake config broken
Date: Wed, 08 Sep 2021 06:22:59 +0000
Message-ID: <63104.c914953526@nixpkgs.nixlore.dev>
In-Reply-To: <63104@nixpkgs.nixlore.dev>
References: <63104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63104#issuecomment-914953526
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, it looks like this _is_ actually fine in boost173-175, so maybe it is fine to close the ticket after all, since boost171 is now removed per #134930, and presumably the next NixOS release will be boost>=1.75:
> 
> ```
> $ grep filename /nix/store/2qn4pzrqpw0nlrq92v4c15nvg85jc0v3-boost-1.75.0-dev/lib/cmake/boost_system-1.75.0/boost_system-config.cmake
> get_filename_component(_BOOST_REAL_CMAKEDIR "${CMAKE_CURRENT_LIST_DIR}/../" REALPATH)
>   get_filename_component(_BOOST_CMAKEDIR_ORIGINAL "/nix/store/njh175giavpvnqpm1yzk6zn6d5pb81x5-boost-1.75.0/lib/cmake" REALPATH)
> get_filename_component(_BOOST_CMAKEDIR "/nix/store/njh175giavpvnqpm1yzk6zn6d5pb81x5-boost-1.75.0/lib/cmake" REALPATH)
> get_filename_component(_BOOST_INCLUDEDIR "${_BOOST_CMAKEDIR}/../../../2qn4pzrqpw0nlrq92v4c15nvg85jc0v3-boost-1.75.0-dev/include/" ABSOLUTE)
> get_filename_component(_BOOST_LIBDIR "${_BOOST_CMAKEDIR}/../" ABSOLUTE)
>   get_filename_component(_BOOST_CMAKEDIR "${CMAKE_CURRENT_LIST_DIR}/../" ABSOLUTE)
> ```

Nice. Then let's do that!
