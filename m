From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] R: 3.6.3 --> 4.0.0 & update packages
Date: Tue, 28 Apr 2020 23:26:03 +0000
Message-ID: <86081.c620906239@nixpkgs.nixlore.dev>
In-Reply-To: <86081@nixpkgs.nixlore.dev>
References: <86081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86081#issuecomment-620906239
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the major version bump may have introduced a breaking change to the R CPP API:

```
[53%] Building CXX object src/cpp/desktop/CMakeFiles/rstudio.dir/DesktopSubMenu.cpp.o
/build/source/src/cpp/r/session/REmbeddedPosix.cpp: In function 'void rstudio::r::session::runEmbeddedR(const rstudio::core::FilePath&, const rstudio::core::FilePath&, bool, bool, SA_TYPE, const rstudio::r::session::Callbacks&, rstudio::r::session::InternalCallbacks*)':
/build/source/src/cpp/r/session/REmbeddedPosix.cpp:107:8: error: 'struct structRstart' has no member named 'R_Slave'
  107 |    Rp->R_Slave = FALSE ;
      |
```
