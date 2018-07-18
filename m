From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Wed, 18 Jul 2018 16:15:13 +0000
Message-ID: <42075.c405988888@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-405988888
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just going to recap my findings when letting it go for a while:
- load_builtin_dll failed to load .so lib for builtin L"winex11.drv": libXext.so.6: cannot open shared object file: No such file or directory
- Wine cannot find the FreeType font library.  To enable Wine to use TrueType fonts please install a version of FreeType greater than or equal to 2.0.5.
- load_builtin_dll failed to load .so lib for builtin L"WLDAP32.dll": libldap_r-2.4.so.2: cannot open shared object file: No such file or directory
- load_builtin_dll failed to load .so lib for builtin L"WININET.dll": libz.so.1: cannot open shared object file: No such file or directory
- load_builtin_dll failed to load .so lib for builtin L"winebus.sys": libudev.so.1: cannot open shared object file: No such file or directory
- load_builtin_dll failed to load .so lib for builtin L"winex11.drv": libX11.so.6: cannot open shared object file: No such file or directory

I see that libXext and freetype are installed, but for whatever reason the version of Wine that Lutris installs isn't seeing them.
