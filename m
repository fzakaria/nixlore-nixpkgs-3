From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osquery: init at 2.5.2
Date: Thu, 13 Jul 2017 05:10:22 +0000
Message-ID: <27347.c314972433@nixpkgs.nixlore.dev>
In-Reply-To: <27347@nixpkgs.nixlore.dev>
References: <27347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27347#issuecomment-314972433
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently builds [the SDK](http://osquery.readthedocs.io/en/stable/development/osquery-sdk/) as a static library, while it would be nice to instead provide a shared library.

Unfortunately, when I add:

```nix
  ${if (!enableStatic) then "OSQUERY_BUILD_SHARED" else null} = true;
  ${if (!enableStatic) then "BUILD_LINK_SHARED" else null} = true;
```

I get the following compile error:

```
[ 29%] Linking CXX shared library libosquery.so
cd /tmp/nix-build-osquery-2.5.2.drv-0/osquery-2.5.2-src/build/osquery && /nix/store/5dh82kd6qppsap7b12llcbp6w4d2i6a9-cmake-3.8.2/bin/cmake -E cmake_link_script CMakeFiles/libosquery_shared.dir/link.txt --verbose=1
/nix/store/3k978nnp7ppjim34di40vwz5f95rsxhw-gcc-wrapper-5.4.0/bin/g++ -fPIC -O3 -DNDEBUG  -shared -Wl,-soname,libosquery.so -o libosquery.so CMakeFiles/libosquery_shared.dir/main/lib.cpp.o config/CMakeFiles/osquery_config.dir/config.cpp.o config/CMakeFiles/osquery_config.dir/packs.cpp.o config/CMakeFiles/osquery_config_parsers.dir/parsers/decorators.cpp.o config/CMakeFiles/osquery_config_parsers.dir/parsers/events_parser.cpp.o config/CMakeFiles/osquery_config_parsers.dir/parsers/file_paths.cpp.o config/CMakeFiles/osquery_config_parsers.dir/parsers/options.cpp.o config/CMakeFiles/osquery_config_parsers.dir/parsers/prometheus_targets.cpp.o config/CMakeFiles/osquery_config_parsers.dir/parsers/views.cpp.o core/CMakeFiles/osquery_core.dir/conversions.cpp.o core/CMakeFiles/osquery_core.dir/init.cpp.o core/CMakeFiles/osquery_core.dir/system.cpp.o core/CMakeFiles/osquery_core.dir/posix/process.cpp.o core/CMakeFiles/osquery_core.dir/posix/process_ops.cpp.o core/CMakeFiles/osquery_core.dir/posix/utils.cpp.o core/CMakeFiles/osquery_core.dir/tables.cpp.o core/CMakeFiles/osquery_core.dir/flags.cpp.o core/CMakeFiles/osquery_core.dir/watcher.cpp.o database/CMakeFiles/osquery_database.dir/database.cpp.o database/CMakeFiles/osquery_database.dir/query.cpp.o database/CMakeFiles/osquery_database.dir/plugins/ephemeral.cpp.o dispatcher/CMakeFiles/osquery_dispatcher.dir/dispatcher.cpp.o distributed/CMakeFiles/osquery_distributed.dir/distributed.cpp.o events/CMakeFiles/osquery_events.dir/events.cpp.o extensions/CMakeFiles/osquery_extensions.dir/__/__/generated/gen-cpp/Extension.cpp.o extensions/CMakeFiles/osquery_extensions.dir/__/__/generated/gen-cpp/ExtensionManager.cpp.o extensions/CMakeFiles/osquery_extensions.dir/__/__/generated/gen-cpp/osquery_types.cpp.o extensions/CMakeFiles/osquery_extensions.dir/extensions.cpp.o extensions/CMakeFiles/osquery_extensions.dir/interface.cpp.o filesystem/CMakeFiles/osquery_filesystem_linux.dir/linux/mem.cpp.o filesystem/CMakeFiles/osquery_filesystem_linux.dir/linux/proc.cpp.o filesystem/CMakeFiles/osquery_filesystem.dir/filesystem.cpp.o filesystem/CMakeFiles/osquery_filesystem.dir/posix/fileops.cpp.o logger/CMakeFiles/osquery_logger.dir/logger.cpp.o registry/CMakeFiles/osquery_registry.dir/registry.cpp.o sql/CMakeFiles/osquery_sql.dir/sql.cpp.o tables/CMakeFiles/osquery_tables_utility.dir/utility/file.cpp.o tables/CMakeFiles/osquery_tables_utility.dir/utility/osquery.cpp.o tables/CMakeFiles/osquery_tables_utility.dir/utility/time.cpp.o CMakeFiles/osquery_amalgamation.dir/__/generated/utils_amalgamation.cpp.o -lpthread -lz -lgflags -lthrift -llz4 -ldl -lsqlite3 -lboost_system -lboost_filesystem -lboost_thread -lboost_context -lrt -lc -lglog -llzma -lbz2 -rdynamic -Wl,-zrelro -Wl,-znow -pie -lgcc_s -Wl,--build-id
/nix/store/f111ij1fc83965m48bf2zqgiaq88fqv5-glibc-2.25/lib/Scrt1.o: In function `_start':
/build/glibc-2.25/csu/../sysdeps/x86_64/start.S:104: undefined reference to `main'
collect2: error: ld returned 1 exit status
```
