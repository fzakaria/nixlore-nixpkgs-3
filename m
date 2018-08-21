From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Tue, 21 Aug 2018 14:36:45 +0000
Message-ID: <43795.c414696997@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-414696997
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think "all-static nixpkgs" even in that form is impossible (or annoyingly hard) to achieve. It's a combination of 1. Some build systems (like CMake) not allowing to compile both static and shared libs at the same time, you only get to choose one. 2. Lots of packages simply not supporting static linking. E.g. native extensions in Python and all those scripting languages will need `dlopen()`. I checked the Buildroot distribution for numbers, and like 15% of their packages don't support static linkage (I grepped for the following:)
````
<... etc ...>
package/libgsm/Config.in:comment "libgsm needs a toolchain w/ dynamic library"
package/libhdhomerun/Config.in:comment "libhdhomerun needs a toolchain w/ threads, dynamic library"
package/libhttpparser/Config.in:comment "libhttpparser needs a toolchain w/ dynamic library"
package/libical/Config.in:comment "libical needs a toolchain w/ C++, dynamic library, wchar"
package/libkcapi/Config.in:comment "hasher application needs a toolchain w/ dynamic library"
package/libkrb5/Config.in:comment "libkrb5 needs a toolchain w/ dynamic library"
package/libmicrohttpd/Config.in:comment "libmicrohttpd https support needs a toolchain w/ wchar, dynamic library"
package/libminiupnpc/Config.in:comment "libminiupnpc needs a toolchain w/ dynamic library"
<... etc. for 300 lines ...>
````
