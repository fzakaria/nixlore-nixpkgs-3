From: "guaraqe" <guaraqe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grive2: init at 0.5.0
Date: Mon, 21 Mar 2016 15:19:02 +0000
Message-ID: <14095.c199335253@nixpkgs.nixlore.dev>
In-Reply-To: <14095@nixpkgs.nixlore.dev>
References: <14095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14095#issuecomment-199335253
X-GitHub-Login: guaraqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build error (no `binutils`) is due to the lack of `bfd.h`.

The runtime error (no `stdenv`) is:
```
exception: /tmp/nix-build-grive2-0.5.0.drv-0/grive2-ae06eccb38b2fe250c9ddeac3e3973f80b8a0aa9-src/libgrive/src/util/OS.cc(57): Throw in function void gr::os::Stat(const string&, gr::DateTime*, off_t*, bool*)
Dynamic exception type: boost::exception_detail::clone_impl<gr::os::Error>
[gr::expt::BacktraceTag*] = #0 0x4a21a9 :0 gr::Exception::Exception()
#1 0x49dda1 :0 gr::os::Error::Error()
#2 0x49dc39 :0 gr::os::Stat(boost::filesystem::path const&, gr::DateTime*, long*, bool*)
#3 0x468fcc :0 gr::Resource::FromLocal(gr::Val&)
#4 0x449ead :0 gr::State::FromLocal(boost::filesystem::path const&, gr::Resource*, gr::Val&)
#5 0x449eff :0 gr::State::FromLocal(boost::filesystem::path const&, gr::Resource*, gr::Val&)
#6 0x44a602 :0 gr::State::FromLocal(boost::filesystem::path const&)
#7 0x44782c :0 gr::Drive::DetectChanges()
#8 0x43a1cb :0 Main(int, char**)
#9 0x4385fb :0 main
#10 0x7ff2e6cc1985 /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib64/libc.so.6 __libc_start_main
#11 0x4391e9 :0 _start

2, "No such file or directory"[boost::errinfo_file_name_*] = ./CellDynamics(J. Simoes)/.#clustering-article.org
[boost::errinfo_api_function_*] = stat
```
The same test works when both are there.
