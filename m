From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: use multiple outputs for GNUInstallDirs
Date: Tue, 25 Dec 2018 22:00:27 +0000
Message-ID: <52859.c449875911@nixpkgs.nixlore.dev>
In-Reply-To: <52859@nixpkgs.nixlore.dev>
References: <52859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52859#issuecomment-449875911
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! This looks good, except that `LIBEXECDIR` seems to belong to the bin output.

This will generate even more warnings like the following for projects that do not use GNUInstallDirs:
```
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_LIBDIR
```
This can be avoided by writing a file with
```
SET(CMAKE_INSTALL_MANDIR "/path/to/lib" CACHE PATH "")
```
and running `cmake` with `-C that/file`.
