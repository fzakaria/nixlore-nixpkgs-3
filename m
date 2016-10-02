From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udpt: init at 2016-02-20
Date: Sun, 02 Oct 2016 20:20:59 +0000
Message-ID: <19171.c250993226@nixpkgs.nixlore.dev>
In-Reply-To: <19171@nixpkgs.nixlore.dev>
References: <19171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19171#issuecomment-250993226
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with the following error:
```
g++ -g -std=gnu++11 -c -o main.o src/main.cpp -DBOOST_LOG_DYN_LINK
src/main.cpp: In function 'void daemonize(const boost::program_options::variables_map&)':
src/main.cpp:65:57: warning: ignoring return value of 'int chdir(const char*)', declared with attribute warn_unused_result [-Wunused-result]
  ::chdir(conf["daemon.chdir"].as<std::string>().c_str());
                                                         ^
g++ -g -std=gnu++11 -c -o udpTracker.o src/udpTracker.cpp -DBOOST_LOG_DYN_LINK
In file included from /nix/store/8sl4jfs3nq0pkq4gg655s3axrxdx7z29-glibc-2.24-dev/include/bits/byteswap.h:35:0,
                 from /nix/store/8sl4jfs3nq0pkq4gg655s3axrxdx7z29-glibc-2.24-dev/include/endian.h:60,
                 from /nix/store/8sl4jfs3nq0pkq4gg655s3axrxdx7z29-glibc-2.24-dev/include/sys/types.h:216,
                 from /nix/store/8sl4jfs3nq0pkq4gg655s3axrxdx7z29-glibc-2.24-dev/include/stdlib.h:275,
                 from /nix/store/hxj3mhv9cwnapzay50dwin8p05s0k89a-gcc-5.4.0/include/c++/5.4.0/cstdlib:72,
                 from /nix/store/hxj3mhv9cwnapzay50dwin8p05s0k89a-gcc-5.4.0/include/c++/5.4.0/bits/stl_algo.h:59,
                 from /nix/store/hxj3mhv9cwnapzay50dwin8p05s0k89a-gcc-5.4.0/include/c++/5.4.0/algorithm:62,
                 from src/udpTracker.hpp:26,
                 from src/udpTracker.cpp:20:
src/udpTracker.cpp: In member function 'void UDPT::UDPTracker::start()':
src/udpTracker.cpp:105:191: error: expected id-expression before '(' token
    BOOST_LOG_SEV(m_logger, boost::log::trivial::info) << "UDP tracker bound on " << ::inet_ntop(AF_INET, reinterpret_cast<LPVOID>(&m_localEndpoint.sin_addr), buff, sizeof(buff)) << ":" << ::htons(m_localEndpoint.sin_port);
                                                                                                                                                                                               ^
make: *** [Makefile:28: udpTracker.o] Error 1
```
