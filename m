From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Anbox fails to build
Date: Sat, 03 Aug 2019 16:25:31 +0000
Message-ID: <65854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65854
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
In file included from /build/source/src/anbox/dbus/skeleton/application_manager.cpp:20:0:
/build/source/src/anbox/dbus/sd_bus_helpers.h: In function 'constexpr sd_bus_vtable anbox::dbus::sdbus::vtable::start(uint64_t)':
/build/source/src/anbox/dbus/sd_bus_helpers.h:33:56: error: missing initializer for member 'sd_bus_vtable::<unnamed union>::<unnamed struct>::features' [-Werror=missing-field-initializers]
   v.x.start = decltype(v.x.start){sizeof(sd_bus_vtable)};
                                                        ^
/build/source/src/anbox/dbus/sd_bus_helpers.h:33:56: error: missing initializer for member 'sd_bus_vtable::<unnamed union>::<unnamed struct>::vtable_format_reference' [-Werror=missing-field-initializers]
/build/source/src/anbox/dbus/sd_bus_helpers.h: In function 'constexpr sd_bus_vtable anbox::dbus::sdbus::vtable::method_o(const char*, const char*, const char*, sd_bus_message_handler_t, size_t, uint64_t)':
/build/source/src/anbox/dbus/sd_bus_helpers.h:52:79: error: missing initializer for member 'sd_bus_vtable::<unnamed union>::<unnamed struct>::names' [-Werror=missing-field-initializers]
   v.x.method = decltype(v.x.method){member, signature, result, handler, offset};
                                                                               ^
/build/source/src/anbox/dbus/sd_bus_helpers.h: In function 'constexpr sd_bus_vtable anbox::dbus::sdbus::vtable::signal(const char*, const char*, uint64_t)':
/build/source/src/anbox/dbus/sd_bus_helpers.h:67:54: error: missing initializer for member 'sd_bus_vtable::<unnamed union>::<unnamed struct>::names' [-Werror=missing-field-initializers]
   v.x.signal = decltype(v.x.signal){member, signature};
                                                      ^
cc1plus: all warnings being treated as errors
make[2]: *** [src/CMakeFiles/anbox-core.dir/build.make:466: src/CMakeFiles/anbox-core.dir/anbox/dbus/skeleton/application_manager.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:963: src/CMakeFiles/anbox-core.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/zl5glxvpfmlyjyy0j8g5n0df9apr31g9-anbox-unstable-2019-05-03.drv' failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65854
