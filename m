From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: Add support for USB redirection
Date: Mon, 07 Jan 2019 23:59:15 +0000
Message-ID: <53202.c452125758@nixpkgs.nixlore.dev>
In-Reply-To: <53202@nixpkgs.nixlore.dev>
References: <53202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53202#issuecomment-452125758
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the build system cannot find udev and dbus-glib:

```
-- Adding dynamic channel client "urbdrc": USB Devices Virtual Channel Extension
-- UDev not found.
-- UDev: You can specify includes: -DUDEV_PATH_INCLUDES=/var/empty/udev/include
--  currently found includes: UDEV_INCLUDE_DIR-NOTFOUND
-- UDev: You can specify libs: -DUDEV_PATH_LIB=/var/empty/udev/lib
--  currently found libs: UDEV_LIBRARIES-NOTFOUND
-- Could NOT find dbus-glib (missing: DBUS_GLIB_INCLUDE_DIR) 
-- Adding dynamic channel client "video": Video optimized remoting Virtual Channel Extension
-- Could NOT find DocBook XSL stylesheets (missing: DOCBOOKXSL_DIR) 
```

I am not very familiar with CMake but I am almost certain dependencies are not supposed to be found using `find_path`:

https://github.com/FreeRDP/FreeRDP/blob/eb1727bb875f27d7e02d47e0cc02f2e6546153e1/cmake/FindUDev.cmake
https://github.com/FreeRDP/FreeRDP/blob/eb1727bb875f27d7e02d47e0cc02f2e6546153e1/cmake/FindDbusGlib.cmake
