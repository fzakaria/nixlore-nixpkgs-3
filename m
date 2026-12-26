From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314-3.14.11-doc
Date: Sat, 26 Dec 2026 10:16:08 +0000
Message-ID: <607579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607579
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce
```shellsession
$ nix build nixpkgs/nixos-unstable#python314.doc
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Sourcing sphinx-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/p021df68lx7lazgxnxhfhhm78r69ipqs-Python-3.14.11.tar.xz
source root is Python-3.14.11
setting SOURCE_DATE_EPOCH to timestamp 1796732655 of file "Python-3.14.11/pyconfig.h.in"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
no Makefile or custom installPhase, doing nothing
Running phase: buildSphinxPhase
@nix { "action": "setPhase", "phase": "buildSphinxPhase" }
Executing buildSphinxPhase
Executing sphinx-build with html builder
[01mRunning Sphinx v9.2.0[39;49;00m
[01mloading translations [en]... [39;49;00mlocale_dir /build/Python-3.14.11/Doc/locales/en/LC_MESSAGES does not exist
locale_dir /build/Python-3.14.11/Doc/locales/en/LC_MESSAGES does not exist
done
[01mmaking output directory... [39;49;00mdone
locale_dir /build/Python-3.14.11/Doc/locales/en/LC_MESSAGES does not exist
locale_dir /build/Python-3.14.11/Doc/locales/en/LC_MESSAGES does not exist
[01mbuilding [mo]: [39;49;00mtargets for 0 po files that are out of date
[01mwriting output... [39;49;00m
[01mbuilding [html]: [39;49;00mtargets for 539 source files that are out of date
[01mupdating environment: [39;49;00mlocale_dir /build/Python-3.14.11/Doc/locales/en/LC_MESSAGES does not exist
[new config] 539 added, 0 changed, 0 removed
[01mreading sources... [39;49;00m[  0%] [35mabout[39;49;00m
[01mreading sources... [39;49;00m[  0%] [35mbugs[39;49;00m
[01mreading sources... [39;49;00m[  1%] [35mbuiltins/constants[39;49;00m
[01mreading sources... [39;49;00m[  1%] [35mbuiltins/exceptions[39;49;00m
[01mreading sources... [39;49;00m[  1%] [35mbuiltins/functions[39;49;00m
[01mreading sources... [39;49;00m[  1%] [35mbuiltins/index[39;49;00m
[01mreading sources... [39;49;00m[  1%] [35mbuiltins/stdtypes[39;49;00m
[01mreading sources... [39;49;00m[  1%] [35mbuiltins/threadsafety[39;49;00m
[01mreading sources... [39;49;00m[  2%] [35mbuiltins/time-complexity[39;49;00m
[01mreading sources... [39;49;00m[  2%] [35mc-api/abstract[39;49;00m
[01mreading sources... [39;49;00m[  2%] [35mc-api/allocation[39;49;00m
[01mreading sources... [39;49;00m[  2%] [35mc-api/apiabiversion[39;49;00m
[01mreading sources... [39;49;00m[  2%] [35mc-api/arg[39;49;00m
[01mreading sources... [39;49;00m[  3%] [35mc-api/bool[39;49;00m
[01mreading sources... [39;49;00m[  3%] [35mc-api/buffer[39;49;00m
[01mreading sources... [39;49;00m[  3%] [35mc-api/bytearray[39;49;00m
[01mreading sources... [39;49;00m[  3%] [35mc-api/bytes[39;49;00m
[01mreading sources... [39;49;00m[  3%] [35mc-api/call[39;49;00m
[01mreading sources... [39;49;00m[  4%] [35mc-api/capsule[39;49;00m
[01mreading sources... [39;49;00m[  4%] [35mc-api/cell[39;49;00m
[01mreading sources... [39;49;00m[  4%] [35mc-api/code[39;49;00m
[01mreading sources... [39;49;00m[  4%] [35mc-api/codec[39;49;00m
[01mreading sources... [39;49;00m[  4%] [35mc-api/complex[39;49;00m
[01mreading sources... [39;49;00m[  4%] [35mc-api/concrete[39;49;00m
[01mreading sources... [39;49;00m[  5%] [35mc-api/contextvars[39;49;00m
[01mreading sources... [39;49;00m[  5%] [35mc-api/conversion[39;49;00m
[01mreading sources... [39;49;00m[  5%] [35mc-api/coro[39;49;00m
[01mreading sources... [39;49;00m[  5%] [35mc-api/curses[39;49;00m
[01mreading sources... [39;49;00m[  5%] [35mc-api/datetime[39;49;00m
[01mreading sources... [39;49;00m[  6%] [35mc-api/descriptor[39;49;00m
[01mreading sources... [39;49;00m[  6%] [35mc-api/dict[39;49;00m
[01mreading sources... [39;49;00m[  6%] [35mc-api/exceptions[39;49;00m
[01mreading sources... [39;49;00m[  6%] [35mc-api/extension-modules[39;49;00m
[01mreading sources... [39;49;00m[  6%] [35mc-api/file[39;49;00m
[01mreading sources... [39;49;00m[  6%] [35mc-api/float[39;49;00m
[01mreading sources... [39;49;00m[  7%] [35mc-api/frame[39;49;00m
[01mreading sources... [39;49;00m[  7%] [35mc-api/function[39;49;00m
[01mreading sources... [39;49;00m[  7%] [35mc-api/gcsupport[39;49;00m
[01mreading sources... [39;49;00m[  7%] [35mc-api/gen[39;49;00m
[01mreading sources... [39;49;00m[  7%] [35mc-api/hash[39;49;00m
[01mreading sources... [39;49;00m[  8%] [35mc-api/import[39;49;00m
[01mreading sources... [39;49;00m[  8%] [35mc-api/index[39;49;00m
[01mreading sources... [39;49;00m[  8%] [35mc-api/init[39;49;00m
[01mreading sources... [39;49;00m[  8%] [35mc-api/init_config[39;49;00m
[01mreading sources... [39;49;00m[  8%] [35mc-api/interp-lifecycle[39;49;00m
[01mreading sources... [39;49;00m[  9%] [35mc-api/intro[39;49;00m
[01mreading sources... [39;49;00m[  9%] [35mc-api/iter[39;49;00m
[01mreading sources... [39;49;00m[  9%] [35mc-api/iterator[39;49;00m
[01mreading sources... [39;49;00m[  9%] [35mc-api/lifecycle[39;49;00m
[01mreading sources... [39;49;00m[  9%] [35mc-api/list[39;49;00m
[01mreading sources... [39;49;00m[  9%] [35mc-api/long[39;49;00m
[01mreading sources... [39;49;00m[ 10%] [35mc-api/mapping[39;49;00m
[01mreading sources... [39;49;00m[ 10%] [35mc-api/marshal[39;49;00m
[01mreading sources... [39;49;00m[ 10%] [35mc-api/memory[39;49;00m
[01mreading sources... [39;49;00m[ 10%] [35mc-api/memoryview[39;49;00m
[01mreading sources... [39;49;00m[ 10%] [35mc-api/method[39;49;00m
[01mreading sources... [39;49;00m[ 11%] [35mc-api/module[39;49;00m
[01mreading sources... [39;49;00m[ 11%] [35mc-api/monitoring[39;49;00m
[01mreading sources... [39;49;00m[ 11%] [35mc-api/none[39;49;00m
[01mreading sources... [39;49;00m[ 11%] [35mc-api/number[39;49;00m
[01mreading sources... [39;49;00m[ 11%] [35mc-api/object[39;49;00m
[01mreading sources... [39;49;00m[ 12%] [35mc-api/objimpl[39;49;00m
[01mreading sources... [39;49;00m[ 12%] [35mc-api/perfmaps[39;49;00m
[01mreading sources... [39;49;00m[ 12%] [35mc-api/picklebuffer[39;49;00m
[01mreading sources... [39;49;00m[ 12%] [35mc-api/profiling[39;49;00m
[01mreading sources... [39;49;00m[ 12%] [35mc-api/pyexpat[39;49;00m
[01mreading sources... [39;49;00m[ 12%] [35mc-api/refcounting[39;49;00m
[01mreading sources... [39;49;00m[ 13%] [35mc-api/reflection[39;49;00m
[01mreading sources... [39;49;00m[ 13%] [35mc-api/sequence[39;49;00m
[01mreading sources... [39;49;00m[ 13%] [35mc-api/set[39;49;00m
[01mreading sources... [39;49;00m[ 13%] [35mc-api/slice[39;49;00m
[01mreading sources... [39;49;00m[ 13%] [35mc-api/stable[39;49;00m
[01mreading sources... [39;49;00m[ 14%] [35mc-api/structures[39;49;00m
[01mreading sources... [39;49;00m[ 14%] [35mc-api/subinterpreters[39;49;00m
[01mreading sources... [39;49;00m[ 14%] [35mc-api/synchronization[39;49;00m
[01mreading sources... [39;49;00m[ 14%] [35mc-api/sys[39;49;00m
[01mreading sources... [39;49;00m[ 14%] [35mc-api/threads[39;49;00m
[01mreading sources... [39;49;00m[ 14%] [35mc-api/time[39;49;00m
[01mreading sources... [39;49;00m[ 15%] [35mc-api/tls[39;49;00m
[01mreading sources... [39;49;00m[ 15%] [35mc-api/tuple[39;49;00m
[01mreading sources... [39;49;00m[ 15%] [35mc-api/type[39;49;00m
[01mreading sources... [39;49;00m[ 15%] [35mc-api/typehints[39;49;00m
[01mreading sources... [39;49;00m[ 15%] [35mc-api/typeobj[39;49;00m
[01mreading sources... [39;49;00m[ 16%] [35mc-api/unicode[39;49;00m
[01mreading sources... [39;49;00m[ 16%] [35mc-api/utilities[39;49;00m
[01mreading sources... [39;49;00m[ 16%] [35mc-api/veryhigh[39;49;00m
[01mreading sources... [39;49;00m[ 16%] [35mc-api/weakref[39;49;00m
[01mreading sources... [39;49;00m[ 16%] [35mcontents[39;49;00m
[01mreading sources... [39;49;00m[ 17%] [35mcopyright[39;49;00m
[01mreading sources... [39;49;00m[ 17%] [35mdeprecations/c-api-pending-removal-in-3.14[39;49;00m
[01mreading sources... [39;49;00m[ 17%] [35mdeprecations/c-api-pending-removal-in-3.15[39;49;00m
[01mreading sources... [39;49;00m[ 17%] [35mdeprecations/c-api-pending-removal-in-3.16[39;49;00m
[01mreading sources... [39;49;00m[ 17%] [35mdeprecations/c-api-pending-removal-in-3.18[39;49;00m
[01mreading sources... [39;49;00m[ 17%] [35mdeprecations/c-api-pending-removal-in-future[39;49;00m
[01mreading sources... [39;49;00m[ 18%] [35mdeprecations/index[39;49;00m
[01mreading sources... [39;49;00m[ 18%] [35mdeprecations/pending-removal-in-3.13[39;49;00m
[01mreading sources... [39;49;00m[ 18%] [35mdeprecations/pending-removal-in-3.14[39;49;00m
[01mreading sources... [39;49;00m[ 18%] [35mdeprecations/pending-removal-in-3.15[39;49;00m
[01mreading sources... [39;49;00m[ 18%] [35mdeprecations/pending-removal-in-3.16[39;49;00m
[01mreading sources... [39;49;00m[ 19%] [35mdeprecations/pending-removal-in-3.17[39;49;00m
[01mreading sources... [39;49;00m[ 19%] [35mdeprecations/pending-removal-in-3.18[39;49;00m
[01mreading sources... [39;49;00m[ 19%] [35mdeprecations/pending-removal-in-3.19[39;49;00m
[01mreading sources... [39;49;00m[ 19%] [35mdeprecations/pending-removal-in-future[39;49;00m
[01mreading sources... [39;49;00m[ 19%] [35mdistributing/index[39;49;00m
[01mreading sources... [39;49;00m[ 19%] [35mextending/building[39;49;00m
[01mreading sources... [39;49;00m[ 20%] [35mextending/embedding[39;49;00m
[01mreading sources... [39;49;00m[ 20%] [35mextending/extending[39;49;00m
[01mreading sources... [39;49;00m[ 20%] [35mextending/index[39;49;00m
[01mreading sources... [39;49;00m[ 20%] [35mextending/newtypes[39;49;00m
[01mreading sources... [39;49;00m[ 20%] [35mextending/newtypes_tutorial[39;49;00m
[01mreading sources... [39;49;00m[ 21%] [35mextending/windows[39;49;00m
[01mreading sources... [39;49;00m[ 21%] [35mfaq/design[39;49;00m
[01mreading sources... [39;49;00m[ 21%] [35mfaq/extending[39;49;00m
[01mreading sources... [39;49;00m[ 21%] [35mfaq/general[39;49;00m
[01mreading sources... [39;49;00m[ 21%] [35mfaq/gui[39;49;00m
[01mreading sources... [39;49;00m[ 22%] [35mfaq/index[39;49;00m
[01mreading sources... [39;49;00m[ 22%] [35mfaq/installed[39;49;00m
[01mreading sources... [39;49;00m[ 22%] [35mfaq/library[39;49;00m
[01mreading sources... [39;49;00m[ 22%] [35mfaq/programming[39;49;00m
[01mreading sources... [39;49;00m[ 22%] [35mfaq/windows[39;49;00m
[01mreading sources... [39;49;00m[ 22%] [35mglossary[39;49;00m
[01mreading sources... [39;49;00m[ 23%] [35mhowto/a-conceptual-overview-of-asyncio[39;49;00m
[01mreading sources... [39;49;00m[ 23%] [35mhowto/annotations[39;49;00m
[01mreading sources... [39;49;00m[ 23%] [35mhowto/argparse[39;49;00m
[01mreading sources... [39;49;00m[ 23%] [35mhowto/argparse-optparse[39;49;00m
[01mreading sources... [39;49;00m[ 23%] [35mhowto/clinic[39;49;00m
[01mreading sources... [39;49;00m[ 24%] [35mhowto/cporting[39;49;00m
[01mreading sources... [39;49;00m[ 24%] [35mhowto/curses[39;49;00m
[01mreading sources... [39;49;00m[ 24%] [35mhowto/descriptor[39;49;00m
[01mreading sources... [39;49;00m[ 24%] [35mhowto/enum[39;49;00m
[01mreading sources... [39;49;00m[ 24%] [35mhowto/free-threading-extensions[39;49;00m
[01mreading sources... [39;49;00m[ 24%] [35mhowto/free-threading-python[39;49;00m
[01mreading sources... [39;49;00m[ 25%] [35mhowto/functional[39;49;00m
[01mreading sources... [39;49;00m[ 25%] [35mhowto/gdb_helpers[39;49;00m
[01mreading sources... [39;49;00m[ 25%] [35mhowto/index[39;49;00m
[01mreading sources... [39;49;00m[ 25%] [35mhowto/instrumentation[39;49;00m
[01mreading sources... [39;49;00m[ 25%] [35mhowto/ipaddress[39;49;00m
[01mreading sources... [39;49;00m[ 26%] [35mhowto/isolating-extensions[39;49;00m
[01mreading sources... [39;49;00m[ 26%] [35mhowto/logging[39;49;00m
[01mreading sources... [39;49;00m[ 26%] [35mhowto/logging-cookbook[39;49;00m
[01mreading sources... [39;49;00m[ 26%] [35mhowto/mro[39;49;00m
[01mreading sources... [39;49;00m[ 26%] [35mhowto/perf_profiling[39;49;00m
[01mreading sources... [39;49;00m[ 27%] [35mhowto/pyporting[39;49;00m
[01mreading sources... [39;49;00m[ 27%] [35mhowto/regex[39;49;00m
[01mreading sources... [39;49;00m[ 27%] [35mhowto/remote_debugging[39;49;00m
[01mreading sources... [39;49;00m[ 27%] [35mhowto/sockets[39;49;00m
[01mreading sources... [39;49;00m[ 27%] [35mhowto/sorting[39;49;00m
[01mreading sources... [39;49;00m[ 27%] [35mhowto/timerfd[39;49;00m
[01mreading sources... [39;49;00m[ 28%] [35mhowto/unicode[39;49;00m
[01mreading sources... [39;49;00m[ 28%] [35mhowto/urllib2[39;49;00m
[01mreading sources... [39;49;00m[ 28%] [35mimprove-page[39;49;00m
[01mreading sources... [39;49;00m[ 28%] [35mimprove-page-nojs[39;49;00m
[01mreading sources... [39;49;00m[ 28%] [35minstalling/index[39;49;00m
[01mreading sources... [39;49;00m[ 29%] [35mlibrary/__future__[39;49;00m
[01mreading sources... [39;49;00m[ 29%] [35mlibrary/__main__[39;49;00m
[01mreading sources... [39;49;00m[ 29%] [35mlibrary/_thread[39;49;00m
[01mreading sources... [39;49;00m[ 29%] [35mlibrary/abc[39;49;00m
[01mreading sources... [39;49;00m[ 29%] [35mlibrary/aifc[39;49;00m
[01mreading sources... [39;49;00m[ 29%] [35mlibrary/allos[39;49;00m
[01mreading sources... [39;49;00m[ 30%] [35mlibrary/annotationlib[39;49;00m
[01mreading sources... [39;49;00m[ 30%] [35mlibrary/archiving[39;49;00m
[01mreading sources... [39;49;00m[ 30%] [35mlibrary/argparse[39;49;00m
[01mreading sources... [39;49;00m[ 30%] [35mlibrary/array[39;49;00m
[01mreading sources... [39;49;00m[ 30%] [35mlibrary/ast[39;49;00m
[01mreading sources... [39;49;00m[ 31%] [35mlibrary/asynchat[39;49;00m
[01mreading sources... [39;49;00m[ 31%] [35mlibrary/asyncio[39;49;00m
[01mreading sources... [39;49;00m[ 31%] [35mlibrary/asyncio-api-index[39;49;00m
[01mreading sources... [39;49;00m[ 31%] [35mlibrary/asyncio-dev[39;49;00m
[01mreading sources... [39;49;00m[ 31%] [35mlibrary/asyncio-eventloop[39;49;00m
[01mreading sources... [39;49;00m[ 32%] [35mlibrary/asyncio-exceptions[39;49;00m
[01mreading sources... [39;49;00m[ 32%] [35mlibrary/asyncio-extending[39;49;00m
[01mreading sources... [39;49;00m[ 32%] [35mlibrary/asyncio-future[39;49;00m
[01mreading sources... [39;49;00m[ 32%] [35mlibrary/asyncio-graph[39;49;00m
[01mreading sources... [39;49;00m[ 32%] [35mlibrary/asyncio-llapi-index[39;49;00m
[01mreading sources... [39;49;00m[ 32%] [35mlibrary/asyncio-platforms[39;49;00m
[01mreading sources... [39;49;00m[ 33%] [35mlibrary/asyncio-policy[39;49;00m
[01mreading sources... [39;49;00m[ 33%] [35mlibrary/asyncio-protocol[39;49;00m
[01mreading sources... [39;49;00m[ 33%] [35mlibrary/asyncio-queue[39;49;00m
[01mreading sources... [39;49;00m[ 33%] [35mlibrary/asyncio-runner[39;49;00m
[01mreading sources... [39;49;00m[ 33%] [35mlibrary/asyncio-stream[39;49;00m
[01mreading sources... [39;49;00m[ 34%] [35mlibrary/asyncio-subprocess[39;49;00m
[01mreading sources... [39;49;00m[ 34%] [35mlibrary/asyncio-sync[39;49;00m
[01mreading sources... [39;49;00m[ 34%] [35mlibrary/asyncio-task[39;49;00m
[01mreading sources... [39;49;00m[ 34%] [35mlibrary/asyncio-threading[39;49;00m
[01mreading sources... [39;49;00m[ 34%] [35mlibrary/asyncio-tools[39;49;00m
[01mreading sources... [39;49;00m[ 35%] [35mlibrary/asyncore[39;49;00m
[01mreading sources... [39;49;00m[ 35%] [35mlibrary/atexit[39;49;00m
[01mreading sources... [39;49;00m[ 35%] [35mlibrary/audioop[39;49;00m
[01mreading sources... [39;49;00m[ 35%] [35mlibrary/audit_events[39;49;00m
[01mreading sources... [39;49;00m[ 35%] [35mlibrary/base64[39;49;00m
[01mreading sources... [39;49;00m[ 35%] [35mlibrary/bdb[39;49;00m
[01mreading sources... [39;49;00m[ 36%] [35mlibrary/binary[39;49;00m
[01mreading sources... [39;49;00m[ 36%] [35mlibrary/binascii[39;49;00m
[01mreading sources... [39;49;00m[ 36%] [35mlibrary/bisect[39;49;00m
[01mreading sources... [39;49;00m[ 36%] [35mlibrary/builtins[39;49;00m
[01mreading sources... [39;49;00m[ 36%] [35mlibrary/bz2[39;49;00m
[01mreading sources... [39;49;00m[ 37%] [35mlibrary/calendar[39;49;00m
[01mreading sources... [39;49;00m[ 37%] [35mlibrary/cgi[39;49;00m
[01mreading sources... [39;49;00m[ 37%] [35mlibrary/cgitb[39;49;00m
[01mreading sources... [39;49;00m[ 37%] [35mlibrary/chunk[39;49;00m
[01mreading sources... [39;49;00m[ 37%] [35mlibrary/cmath[39;49;00m
[01mreading sources... [39;49;00m[ 37%] [35mlibrary/cmd[39;49;00m
[01mreading sources... [39;49;00m[ 38%] [35mlibrary/cmdline[39;49;00m
[01mreading sources... [39;49;00m[ 38%] [35mlibrary/cmdlinelibs[39;49;00m
[01mreading sources... [39;49;00m[ 38%] [35mlibrary/code[39;49;00m
[01mreading sources... [39;49;00m[ 38%] [35mlibrary/codecs[39;49;00m
[01mreading sources... [39;49;00m[ 38%] [35mlibrary/codeop[39;49;00m
[01mreading sources... [39;49;00m[ 39%] [35mlibrary/collections[39;49;00m
[01mreading sources... [39;49;00m[ 39%] [35mlibrary/collections.abc[39;49;00m
[01mreading sources... [39;49;00m[ 39%] [35mlibrary/colorsys[39;49;00m
[01mreading sources... [39;49;00m[ 39%] [35mlibrary/compileall[39;49;00m
[01mreading sources... [39;49;00m[ 39%] [35mlibrary/compression[39;49;00m
[01mreading sources... [39;49;00m[ 40%] [35mlibrary/compression.zstd[39;49;00m
[01mreading sources... [39;49;00m[ 40%] [35mlibrary/concurrency[39;49;00m
[01mreading sources... [39;49;00m[ 40%] [35mlibrary/concurrent[39;49;00m
[01mreading sources... [39;49;00m[ 40%] [35mlibrary/concurrent.futures[39;49;00m
[01mreading sources... [39;49;00m[ 40%] [35mlibrary/concurrent.interpreters[39;49;00m
[01mreading sources... [39;49;00m[ 40%] [35mlibrary/configparser[39;49;00m
[01mreading sources... [39;49;00m[ 41%] [35mlibrary/contextlib[39;49;00m
[01mreading sources... [39;49;00m[ 41%] [35mlibrary/contextvars[39;49;00m
[01mreading sources... [39;49;00m[ 41%] [35mlibrary/copy[39;49;00m
[01mreading sources... [39;49;00m[ 41%] [35mlibrary/copyreg[39;49;00m
[01mreading sources... [39;49;00m[ 41%] [35mlibrary/crypt[39;49;00m
[01mreading sources... [39;49;00m[ 42%] [35mlibrary/crypto[39;49;00m
[01mreading sources... [39;49;00m[ 42%] [35mlibrary/csv[39;49;00m
[01mreading sources... [39;49;00m[ 42%] [35mlibrary/ctypes[39;49;00m
[01mreading sources... [39;49;00m[ 42%] [35mlibrary/curses[39;49;00m
[01mreading sources... [39;49;00m[ 42%] [35mlibrary/curses.ascii[39;49;00m
[01mreading sources... [39;49;00m[ 42%] [35mlibrary/curses.panel[39;49;00m
[01mreading sources... [39;49;00m[ 43%] [35mlibrary/custominterp[39;49;00m
[01mreading sources... [39;49;00m[ 43%] [35mlibrary/dataclasses[39;49;00m
[01mreading sources... [39;49;00m[ 43%] [35mlibrary/datatypes[39;49;00m
[01mreading sources... [39;49;00m[ 43%] [35mlibrary/datetime[39;49;00m
[01mreading sources... [39;49;00m[ 43%] [35mlibrary/dbm[39;49;00m
[01mreading sources... [39;49;00m[ 44%] [35mlibrary/debug[39;49;00m
[01mreading sources... [39;49;00m[ 44%] [35mlibrary/decimal[39;49;00m
[01mreading sources... [39;49;00m[ 44%] [35mlibrary/development[39;49;00m
[01mreading sources... [39;49;00m[ 44%] [35mlibrary/devmode[39;49;00m
[01mreading sources... [39;49;00m[ 44%] [35mlibrary/dialog[39;49;00m
[01mreading sources... [39;49;00m[ 45%] [35mlibrary/difflib[39;49;00m
[01mreading sources... [39;49;00m[ 45%] [35mlibrary/dis[39;49;00m
[01mreading sources... [39;49;00m[ 45%] [35mlibrary/distribution[39;49;00m
[01mreading sources... [39;49;00m[ 45%] [35mlibrary/distutils[39;49;00m
[01mreading sources... [39;49;00m[ 45%] [35mlibrary/doctest[39;49;00m
[01mreading sources... [39;49;00m[ 45%] [35mlibrary/email[39;49;00m
[01mreading sources... [39;49;00m[ 46%] [35mlibrary/email.charset[39;49;00m
[01mreading sources... [39;49;00m[ 46%] [35mlibrary/email.compat32-message[39;49;00m
[01mreading sources... [39;49;00m[ 46%] [35mlibrary/email.contentmanager[39;49;00m
[01mreading sources... [39;49;00m[ 46%] [35mlibrary/email.encoders[39;49;00m
[01mreading sources... [39;49;00m[ 46%] [35mlibrary/email.errors[39;49;00m
[01mreading sources... [39;49;00m[ 47%] [35mlibrary/email.examples[39;49;00m
[01mreading sources... [39;49;00m[ 47%] [35mlibrary/email.generator[39;49;00m
[01mreading sources... [39;49;00m[ 47%] [35mlibrary/email.header[39;49;00m
[01mreading sources... [39;49;00m[ 47%] [35mlibrary/email.headerregistry[39;49;00m
[01mreading sources... [39;49;00m[ 47%] [35mlibrary/email.iterators[39;49;00m
[01mreading sources... [39;49;00m[ 47%] [35mlibrary/email.message[39;49;00m
[01mreading sources... [39;49;00m[ 48%] [35mlibrary/email.mime[39;49;00m
[01mreading sources... [39;49;00m[ 48%] [35mlibrary/email.parser[39;49;00m
[01mreading sources... [39;49;00m[ 48%] [35mlibrary/email.policy[39;49;00m
[01mreading sources... [39;49;00m[ 48%] [35mlibrary/email.utils[39;49;00m
[01mreading sources... [39;49;00m[ 48%] [35mlibrary/ensurepip[39;49;00m
[01mreading sources... [39;49;00m[ 49%] [35mlibrary/enum[39;49;00m
[01mreading sources... [39;49;00m[ 49%] [35mlibrary/errno[39;49;00m
[01mreading sources... [39;49;00m[ 49%] [35mlibrary/faulthandler[39;49;00m
[01mreading sources... [39;49;00m[ 49%] [35mlibrary/fcntl[39;49;00m
[01mreading sources... [39;49;00m[ 49%] [35mlibrary/filecmp[39;49;00m
[01mreading sources... [39;49;00m[ 50%] [35mlibrary/fileformats[39;49;00m
[01mreading sources... [39;49;00m[ 50%] [35mlibrary/fileinput[39;49;00m
[01mreading sources... [39;49;00m[ 50%] [35mlibrary/filesys[39;49;00m
[01mreading sources... [39;49;00m[ 50%] [35mlibrary/fnmatch[39;49;00m
[01mreading sources... [39;49;00m[ 50%] [35mlibrary/fractions[39;49;00m
[01mreading sources... [39;49;00m[ 50%] [35mlibrary/frameworks[39;49;00m
[01mreading sources... [39;49;00m[ 51%] [35mlibrary/ftplib[39;49;00m
[01mreading sources... [39;49;00m[ 51%] [35mlibrary/functional[39;49;00m
[01mreading sources... [39;49;00m[ 51%] [35mlibrary/functools[39;49;00m
[01mreading sources... [39;49;00m[ 51%] [35mlibrary/gc[39;49;00m
[01mreading sources... [39;49;00m[ 51%] [35mlibrary/getopt[39;49;00m
[01mreading sources... [39;49;00m[ 52%] [35mlibrary/getpass[39;49;00m
[01mreading sources... [39;49;00m[ 52%] [35mlibrary/gettext[39;49;00m
[01mreading sources... [39;49;00m[ 52%] [35mlibrary/glob[39;49;00m
[01mreading sources... [39;49;00m[ 52%] [35mlibrary/graphlib[39;49;00m
[01mreading sources... [39;49;00m[ 52%] [35mlibrary/grp[39;49;00m
[01mreading sources... [39;49;00m[ 53%] [35mlibrary/gzip[39;49;00m
[01mreading sources... [39;49;00m[ 53%] [35mlibrary/hashlib[39;49;00m
[01mreading sources... [39;49;00m[ 53%] [35mlibrary/heapq[39;49;00m
[01mreading sources... [39;49;00m[ 53%] [35mlibrary/hmac[39;49;00m
[01mreading sources... [39;49;00m[ 53%] [35mlibrary/html[39;49;00m
[01mreading sources... [39;49;00m[ 53%] [35mlibrary/html.entities[39;49;00m
[01mreading sources... [39;49;00m[ 54%] [35mlibrary/html.parser[39;49;00m
[01mreading sources... [39;49;00m[ 54%] [35mlibrary/http[39;49;00m
[01mreading sources... [39;49;00m[ 54%] [35mlibrary/http.client[39;49;00m
[01mreading sources... [39;49;00m[ 54%] [35mlibrary/http.cookiejar[39;49;00m
[01mreading sources... [39;49;00m[ 54%] [35mlibrary/http.cookies[39;49;00m
[01mreading sources... [39;49;00m[ 55%] [35mlibrary/http.server[39;49;00m
[01mreading sources... [39;49;00m[ 55%] [35mlibrary/i18n[39;49;00m
[01mreading sources... [39;49;00m[ 55%] [35mlibrary/idle[39;49;00m
[01mreading sources... [39;49;00m[ 55%] [35mlibrary/imaplib[39;49;00m
[01mreading sources... [39;49;00m[ 55%] [35mlibrary/imghdr[39;49;00m
[01mreading sources... [39;49;00m[ 55%] [35mlibrary/imp[39;49;00m
[01mreading sources... [39;49;00m[ 56%] [35mlibrary/importlib[39;49;00m
[01mreading sources... [39;49;00m[ 56%] [35mlibrary/importlib.metadata[39;49;00m
[01mreading sources... [39;49;00m[ 56%] [35mlibrary/importlib.resources[39;49;00m
[01mreading sources... [39;49;00m[ 56%] [35mlibrary/importlib.resources.abc[39;49;00m
[01mreading sources... [39;49;00m[ 56%] [35mlibrary/index[39;49;00m
[01mreading sources... [39;49;00m[ 57%] [35mlibrary/inspect[39;49;00m
[01mreading sources... [39;49;00m[ 57%] [35mlibrary/internet[39;49;00m
[01mreading sources... [39;49;00m[ 57%] [35mlibrary/intro[39;49;00m
[01mreading sources... [39;49;00m[ 57%] [35mlibrary/io[39;49;00m
[01mreading sources... [39;49;00m[ 57%] [35mlibrary/ipaddress[39;49;00m
[01mreading sources... [39;49;00m[ 58%] [35mlibrary/ipc[39;49;00m
[01mreading sources... [39;49;00m[ 58%] [35mlibrary/itertools[39;49;00m
[01mreading sources... [39;49;00m[ 58%] [35mlibrary/json[39;49;00m
[01mreading sources... [39;49;00m[ 58%] [35mlibrary/keyword[39;49;00m
[01mreading sources... [39;49;00m[ 58%] [35mlibrary/language[39;49;00m
[01mreading sources... [39;49;00m[ 58%] [35mlibrary/linecache[39;49;00m
[01mreading sources... [39;49;00m[ 59%] [35mlibrary/locale[39;49;00m
[01mreading sources... [39;49;00m[ 59%] [35mlibrary/logging[39;49;00m
[01mreading sources... [39;49;00m[ 59%] [35mlibrary/logging.config[39;49;00m
[01mreading sources... [39;49;00m[ 59%] [35mlibrary/logging.handlers[39;49;00m
[01mreading sources... [39;49;00m[ 59%] [35mlibrary/lzma[39;49;00m
[01mreading sources... [39;49;00m[ 60%] [35mlibrary/mailbox[39;49;00m
[01mreading sources... [39;49;00m[ 60%] [35mlibrary/mailcap[39;49;00m
[01mreading sources... [39;49;00m[ 60%] [35mlibrary/markup[39;49;00m
[01mreading sources... [39;49;00m[ 60%] [35mlibrary/marshal[39;49;00m
[01mreading sources... [39;49;00m[ 60%] [35mlibrary/math[39;49;00m
[01mreading sources... [39;49;00m[ 60%] [35mlibrary/mimetypes[39;49;00m
[01mreading sources... [39;49;00m[ 61%] [35mlibrary/mm[39;49;00m
[01mreading sources... [39;49;00m[ 61%] [35mlibrary/mmap[39;49;00m
[01mreading sources... [39;49;00m[ 61%] [35mlibrary/modulefinder[39;49;00m
[01mreading sources... [39;49;00m[ 61%] [35mlibrary/modules[39;49;00m
[01mreading sources... [39;49;00m[ 61%] [35mlibrary/msilib[39;49;00m
[01mreading sources... [39;49;00m[ 62%] [35mlibrary/msvcrt[39;49;00m
[01mreading sources... [39;49;00m[ 62%] [35mlibrary/multiprocessing[39;49;00m
[01mreading sources... [39;49;00m[ 62%] [35mlibrary/multiprocessing.shared_memory[39;49;00m
[01mreading sources... [39;49;00m[ 62%] [35mlibrary/netdata[39;49;00m
[01mreading sources... [39;49;00m[ 62%] [35mlibrary/netrc[39;49;00m
[01mreading sources... [39;49;00m[ 63%] [35mlibrary/nis[39;49;00m
[01mreading sources... [39;49;00m[ 63%] [35mlibrary/nntplib[39;49;00m
[01mreading sources... [39;49;00m[ 63%] [35mlibrary/numbers[39;49;00m
[01mreading sources... [39;49;00m[ 63%] [35mlibrary/numeric[39;49;00m
[01mreading sources... [39;49;00m[ 63%] [35mlibrary/operator[39;49;00m
[01mreading sources... [39;49;00m[ 63%] [35mlibrary/optparse[39;49;00m
[01mreading sources... [39;49;00m[ 64%] [35mlibrary/os[39;49;00m
[01mreading sources... [39;49;00m[ 64%] [35mlibrary/os.path[39;49;00m
[01mreading sources... [39;49;00m[ 64%] [35mlibrary/ossaudiodev[39;49;00m
[01mreading sources... [39;49;00m[ 64%] [35mlibrary/pathlib[39;49;00m
[01mreading sources... [39;49;00m[ 64%] [35mlibrary/pdb[39;49;00m
[01mreading sources... [39;49;00m[ 65%] [35mlibrary/persistence[39;49;00m
[01mreading sources... [39;49;00m[ 65%] [35mlibrary/pickle[39;49;00m
[01mreading sources... [39;49;00m[ 65%] [35mlibrary/pickletools[39;49;00m
[01mreading sources... [39;49;00m[ 65%] [35mlibrary/pipes[39;49;00m
[01mreading sources... [39;49;00m[ 65%] [35mlibrary/pkgutil[39;49;00m
[01mreading sources... [39;49;00m[ 65%] [35mlibrary/platform[39;49;00m
[01mreading sources... [39;49;00m[ 66%] [35mlibrary/plistlib[39;49;00m
[01mreading sources... [39;49;00m[ 66%] [35mlibrary/poplib[39;49;00m
[01mreading sources... [39;49;00m[ 66%] [35mlibrary/posix[39;49;00m
[01mreading sources... [39;49;00m[ 66%] [35mlibrary/pprint[39;49;00m
[01mreading sources... [39;49;00m[ 66%] [35mlibrary/profile[39;49;00m
[01mreading sources... [39;49;00m[ 67%] [35mlibrary/pty[39;49;00m
[01mreading sources... [39;49;00m[ 67%] [35mlibrary/pwd[39;49;00m
[01mreading sources... [39;49;00m[ 67%] [35mlibrary/py_compile[39;49;00m
[01mreading sources... [39;49;00m[ 67%] [35mlibrary/pyclbr[39;49;00m
[01mreading sources... [39;49;00m[ 67%] [35mlibrary/pydoc[39;49;00m
[01mreading sources... [39;49;00m[ 68%] [35mlibrary/pyexpat[39;49;00m
[01mreading sources... [39;49;00m[ 68%] [35mlibrary/python[39;49;00m
[01mreading sources... [39;49;00m[ 68%] [35mlibrary/queue[39;49;00m
[01mreading sources... [39;49;00m[ 68%] [35mlibrary/quopri[39;49;00m
[01mreading sources... [39;49;00m[ 68%] [35mlibrary/random[39;49;00m
[01mreading sources... [39;49;00m[ 68%] [35mlibrary/re[39;49;00m
[01mreading sources... [39;49;00m[ 69%] [35mlibrary/readline[39;49;00m
[01mreading sources... [39;49;00m[ 69%] [35mlibrary/removed[39;49;00m
[01mreading sources... [39;49;00m[ 69%] [35mlibrary/reprlib[39;49;00m
[01mreading sources... [39;49;00m[ 69%] [35mlibrary/resource[39;49;00m
[01mreading sources... [39;49;00m[ 69%] [35mlibrary/rlcompleter[39;49;00m
[01mreading sources... [39;49;00m[ 70%] [35mlibrary/runpy[39;49;00m
[01mreading sources... [39;49;00m[ 70%] [35mlibrary/sched[39;49;00m
[01mreading sources... [39;49;00m[ 70%] [35mlibrary/secrets[39;49;00m
[01mreading sources... [39;49;00m[ 70%] [35mlibrary/security_warnings[39;49;00m
[01mreading sources... [39;49;00m[ 70%] [35mlibrary/select[39;49;00m
[01mreading sources... [39;49;00m[ 71%] [35mlibrary/selectors[39;49;00m
[01mreading sources... [39;49;00m[ 71%] [35mlibrary/shelve[39;49;00m
[01mreading sources... [39;49;00m[ 71%] [35mlibrary/shlex[39;49;00m
[01mreading sources... [39;49;00m[ 71%] [35mlibrary/shutil[39;49;00m
[01mreading sources... [39;49;00m[ 71%] [35mlibrary/signal[39;49;00m
[01mreading sources... [39;49;00m[ 71%] [35mlibrary/site[39;49;00m
[01mreading sources... [39;49;00m[ 72%] [35mlibrary/smtpd[39;49;00m
[01mreading sources... [39;49;00m[ 72%] [35mlibrary/smtplib[39;49;00m
[01mreading sources... [39;49;00m[ 72%] [35mlibrary/sndhdr[39;49;00m
[01mreading sources... [39;49;00m[ 72%] [35mlibrary/socket[39;49;00m
[01mreading sources... [39;49;00m[ 72%] [35mlibrary/socketserver[39;49;00m
[01mreading sources... [39;49;00m[ 73%] [35mlibrary/spwd[39;49;00m
[01mreading sources... [39;49;00m[ 73%] [35mlibrary/sqlite3[39;49;00m
[01mreading sources... [39;49;00m[ 73%] [35mlibrary/ssl[39;49;00m
[01mreading sources... [39;49;00m[ 73%] [35mlibrary/stat[39;49;00m
[01mreading sources... [39;49;00m[ 73%] [35mlibrary/statistics[39;49;00m
[01mreading sources... [39;49;00m[ 73%] [35mlibrary/string[39;49;00m
[01mreading sources... [39;49;00m[ 74%] [35mlibrary/string.templatelib[39;49;00m
[01mreading sources... [39;49;00m[ 74%] [35mlibrary/stringprep[39;49;00m
[01mreading sources... [39;49;00m[ 74%] [35mlibrary/struct[39;49;00m
[01mreading sources... [39;49;00m[ 74%] [35mlibrary/subprocess[39;49;00m
[01mreading sources... [39;49;00m[ 74%] [35mlibrary/sunau[39;49;00m
[01mreading sources... [39;49;00m[ 75%] [35mlibrary/superseded[39;49;00m
[01mreading sources... [39;49;00m[ 75%] [35mlibrary/symtable[39;49;00m
[01mreading sources... [39;49;00m[ 75%] [35mlibrary/sys[39;49;00m
[01mreading sources... [39;49;00m[ 75%] [35mlibrary/sys.monitoring[39;49;00m
[01mreading sources... [39;49;00m[ 75%] [35mlibrary/sys_path_init[39;49;00m
[01mreading sources... [39;49;00m[ 76%] [35mlibrary/sysconfig[39;49;00m
[01mreading sources... [39;49;00m[ 76%] [35mlibrary/syslog[39;49;00m
[01mreading sources... [39;49;00m[ 76%] [35mlibrary/tabnanny[39;49;00m
[01mreading sources... [39;49;00m[ 76%] [35mlibrary/tarfile[39;49;00m
[01mreading sources... [39;49;00m[ 76%] [35mlibrary/telnetlib[39;49;00m
[01mreading sources... [39;49;00m[ 76%] [35mlibrary/tempfile[39;49;00m
[01mreading sources... [39;49;00m[ 77%] [35mlibrary/termios[39;49;00m
[01mreading sources... [39;49;00m[ 77%] [35mlibrary/test[39;49;00m
[01mreading sources... [39;49;00m[ 77%] [35mlibrary/text[39;49;00m
[01mreading sources... [39;49;00m[ 77%] [35mlibrary/textwrap[39;49;00m
[01mreading sources... [39;49;00m[ 77%] [35mlibrary/threading[39;49;00m
[01mreading sources... [39;49;00m[ 78%] [35mlibrary/time[39;49;00m
[01mreading sources... [39;49;00m[ 78%] [35mlibrary/timeit[39;49;00m
[01mreading sources... [39;49;00m[ 78%] [35mlibrary/tk[39;49;00m
[01mreading sources... [39;49;00m[ 78%] [35mlibrary/tkinter[39;49;00m
[01mreading sources... [39;49;00m[ 78%] [35mlibrary/tkinter.colorchooser[39;49;00m
[01mreading sources... [39;49;00m[ 78%] [35mlibrary/tkinter.dnd[39;49;00m
[01mreading sources... [39;49;00m[ 79%] [35mlibrary/tkinter.font[39;49;00m
[01mreading sources... [39;49;00m[ 79%] [35mlibrary/tkinter.messagebox[39;49;00m
[01mreading sources... [39;49;00m[ 79%] [35mlibrary/tkinter.scrolledtext[39;49;00m
[01mreading sources... [39;49;00m[ 79%] [35mlibrary/tkinter.ttk[39;49;00m
[01mreading sources... [39;49;00m[ 79%] [35mlibrary/token[39;49;00m
[01mreading sources... [39;49;00m[ 80%] [35mlibrary/tokenize[39;49;00m
[01mreading sources... [39;49;00m[ 80%] [35mlibrary/tomllib[39;49;00m
[01mreading sources... [39;49;00m[ 80%] [35mlibrary/trace[39;49;00m
[01mreading sources... [39;49;00m[ 80%] [35mlibrary/traceback[39;49;00m
[01mreading sources... [39;49;00m[ 80%] [35mlibrary/tracemalloc[39;49;00m
[01mreading sources... [39;49;00m[ 81%] [35mlibrary/tty[39;49;00m
[01mreading sources... [39;49;00m[ 81%] [35mlibrary/turtle[39;49;00m
[01mreading sources... [39;49;00m[ 81%] [35mlibrary/types[39;49;00m
[01mreading sources... [39;49;00m[ 81%] [35mlibrary/typing[39;49;00m
[01mreading sources... [39;49;00m[ 81%] [35mlibrary/unicodedata[39;49;00m
[01mreading sources... [39;49;00m[ 81%] [35mlibrary/unittest[39;49;00m
[01mreading sources... [39;49;00m[ 82%] [35mlibrary/unittest.mock[39;49;00m
[01mreading sources... [39;49;00m[ 82%] [35mlibrary/unittest.mock-examples[39;49;00m
[01mreading sources... [39;49;00m[ 82%] [35mlibrary/unix[39;49;00m
[01mreading sources... [39;49;00m[ 82%] [35mlibrary/urllib[39;49;00m
[01mreading sources... [39;49;00m[ 82%] [35mlibrary/urllib.error[39;49;00m
[01mreading sources... [39;49;00m[ 83%] [35mlibrary/urllib.parse[39;49;00m
[01mreading sources... [39;49;00m[ 83%] [35mlibrary/urllib.request[39;49;00m
[01mreading sources... [39;49;00m[ 83%] [35mlibrary/urllib.robotparser[39;49;00m
[01mreading sources... [39;49;00m[ 83%] [35mlibrary/uu[39;49;00m
[01mreading sources... [39;49;00m[ 83%] [35mlibrary/uuid[39;49;00m
[01mreading sources... [39;49;00m[ 83%] [35mlibrary/venv[39;49;00m
[01mreading sources... [39;49;00m[ 84%] [35mlibrary/warnings[39;49;00m
[01mreading sources... [39;49;00m[ 84%] [35mlibrary/wave[39;49;00m
[01mreading sources... [39;49;00m[ 84%] [35mlibrary/weakref[39;49;00m
[01mreading sources... [39;49;00m[ 84%] [35mlibrary/webbrowser[39;49;00m
[01mreading sources... [39;49;00m[ 84%] [35mlibrary/windows[39;49;00m
[01mreading sources... [39;49;00m[ 85%] [35mlibrary/winreg[39;49;00m
[01mreading sources... [39;49;00m[ 85%] [35mlibrary/winsound[39;49;00m
[01mreading sources... [39;49;00m[ 85%] [35mlibrary/wsgiref[39;49;00m
[01mreading sources... [39;49;00m[ 85%] [35mlibrary/xdrlib[39;49;00m
[01mreading sources... [39;49;00m[ 85%] [35mlibrary/xml[39;49;00m
[01mreading sources... [39;49;00m[ 86%] [35mlibrary/xml.dom[39;49;00m
[01mreading sources... [39;49;00m[ 86%] [35mlibrary/xml.dom.minidom[39;49;00m
[01mreading sources... [39;49;00m[ 86%] [35mlibrary/xml.dom.pulldom[39;49;00m
[01mreading sources... [39;49;00m[ 86%] [35mlibrary/xml.etree.elementtree[39;49;00m
[01mreading sources... [39;49;00m[ 86%] [35mlibrary/xml.sax[39;49;00m
[01mreading sources... [39;49;00m[ 86%] [35mlibrary/xml.sax.handler[39;49;00m
[01mreading sources... [39;49;00m[ 87%] [35mlibrary/xml.sax.reader[39;49;00m
[01mreading sources... [39;49;00m[ 87%] [35mlibrary/xml.sax.utils[39;49;00m
[01mreading sources... [39;49;00m[ 87%] [35mlibrary/xmlrpc[39;49;00m
[01mreading sources... [39;49;00m[ 87%] [35mlibrary/xmlrpc.client[39;49;00m
[01mreading sources... [39;49;00m[ 87%] [35mlibrary/xmlrpc.server[39;49;00m
[01mreading sources... [39;49;00m[ 88%] [35mlibrary/zipapp[39;49;00m
[01mreading sources... [39;49;00m[ 88%] [35mlibrary/zipfile[39;49;00m
[01mreading sources... [39;49;00m[ 88%] [35mlibrary/zipimport[39;49;00m
[01mreading sources... [39;49;00m[ 88%] [35mlibrary/zlib[39;49;00m
[01mreading sources... [39;49;00m[ 88%] [35mlibrary/zoneinfo[39;49;00m
[01mreading sources... [39;49;00m[ 88%] [35mlicense[39;49;00m
[01mreading sources... [39;49;00m[ 89%] [35mreference/compound_stmts[39;49;00m
[01mreading sources... [39;49;00m[ 89%] [35mreference/datamodel[39;49;00m
[01mreading sources... [39;49;00m[ 89%] [35mreference/executionmodel[39;49;00m
[01mreading sources... [39;49;00m[ 89%] [35mreference/expressions[39;49;00m
[01mreading sources... [39;49;00m[ 89%] [35mreference/grammar[39;49;00m
[01mreading sources... [39;49;00m[ 90%] [35mreference/import[39;49;00m
[01mreading sources... [39;49;00m[ 90%] [35mreference/index[39;49;00m
[01mreading sources... [39;49;00m[ 90%] [35mreference/introduction[39;49;00m
[01mreading sources... [39;49;00m[ 90%] [35mreference/lexical_analysis[39;49;00m
[01mreading sources... [39;49;00m[ 90%] [35mreference/simple_stmts[39;49;00m
[01mreading sources... [39;49;00m[ 91%] [35mreference/toplevel_components[39;49;00m
[01mreading sources... [39;49;00m[ 91%] [35mtutorial/appendix[39;49;00m
[01mreading sources... [39;49;00m[ 91%] [35mtutorial/appetite[39;49;00m
[01mreading sources... [39;49;00m[ 91%] [35mtutorial/classes[39;49;00m
[01mreading sources... [39;49;00m[ 91%] [35mtutorial/controlflow[39;49;00m
[01mreading sources... [39;49;00m[ 91%] [35mtutorial/datastructures[39;49;00m
[01mreading sources... [39;49;00m[ 92%] [35mtutorial/errors[39;49;00m
[01mreading sources... [39;49;00m[ 92%] [35mtutorial/floatingpoint[39;49;00m
[01mreading sources... [39;49;00m[ 92%] [35mtutorial/index[39;49;00m
[01mreading sources... [39;49;00m[ 92%] [35mtutorial/inputoutput[39;49;00m
[01mreading sources... [39;49;00m[ 92%] [35mtutorial/interactive[39;49;00m
[01mreading sources... [39;49;00m[ 93%] [35mtutorial/interpreter[39;49;00m
[01mreading sources... [39;49;00m[ 93%] [35mtutorial/introduction[39;49;00m
[01mreading sources... [39;49;00m[ 93%] [35mtutorial/modules[39;49;00m
[01mreading sources... [39;49;00m[ 93%] [35mtutorial/stdlib[39;49;00m
[01mreading sources... [39;49;00m[ 93%] [35mtutorial/stdlib2[39;49;00m
[01mreading sources... [39;49;00m[ 94%] [35mtutorial/venv[39;49;00m
[01mreading sources... [39;49;00m[ 94%] [35mtutorial/whatnow[39;49;00m
[01mreading sources... [39;49;00m[ 94%] [35musing/android[39;49;00m
[01mreading sources... [39;49;00m[ 94%] [35musing/cmdline[39;49;00m
[01mreading sources... [39;49;00m[ 94%] [35musing/configure[39;49;00m
[01mreading sources... [39;49;00m[ 94%] [35musing/editors[39;49;00m
[01mreading sources... [39;49;00m[ 95%] [35musing/index[39;49;00m
[01mreading sources... [39;49;00m[ 95%] [35musing/ios[39;49;00m
[01mreading sources... [39;49;00m[ 95%] [35musing/mac[39;49;00m
[01mreading sources... [39;49;00m[ 95%] [35musing/unix[39;49;00m
[01mreading sources... [39;49;00m[ 95%] [35musing/windows[39;49;00m
[01mreading sources... [39;49;00m[ 96%] [35mwhatsnew/2.0[39;49;00m
[01mreading sources... [39;49;00m[ 96%] [35mwhatsnew/2.1[39;49;00m
[01mreading sources... [39;49;00m[ 96%] [35mwhatsnew/2.2[39;49;00m
[01mreading sources... [39;49;00m[ 96%] [35mwhatsnew/2.3[39;49;00m
[01mreading sources... [39;49;00m[ 96%] [35mwhatsnew/2.4[39;49;00m
[01mreading sources... [39;49;00m[ 96%] [35mwhatsnew/2.5[39;49;00m
[01mreading sources... [39;49;00m[ 97%] [35mwhatsnew/2.6[39;49;00m
[01mreading sources... [39;49;00m[ 97%] [35mwhatsnew/2.7[39;49;00m
[01mreading sources... [39;49;00m[ 97%] [35mwhatsnew/3.0[39;49;00m
[01mreading sources... [39;49;00m[ 97%] [35mwhatsnew/3.1[39;49;00m
[01mreading sources... [39;49;00m[ 97%] [35mwhatsnew/3.10[39;49;00m
[01mreading sources... [39;49;00m[ 98%] [35mwhatsnew/3.11[39;49;00m
[01mreading sources... [39;49;00m[ 98%] [35mwhatsnew/3.12[39;49;00m
[01mreading sources... [39;49;00m[ 98%] [35mwhatsnew/3.13[39;49;00m
[01mreading sources... [39;49;00m[ 98%] [35mwhatsnew/3.14[39;49;00m
[01mreading sources... [39;49;00m[ 98%] [35mwhatsnew/3.2[39;49;00m
[01mreading sources... [39;49;00m[ 99%] [35mwhatsnew/3.3[39;49;00m
[01mreading sources... [39;49;00m[ 99%] [35mwhatsnew/3.4[39;49;00m
[01mreading sources... [39;49;00m[ 99%] [35mwhatsnew/3.5[39;49;00m
[01mreading sources... [39;49;00m[ 99%] [35mwhatsnew/3.6[39;49;00m
[01mreading sources... [39;49;00m[ 99%] [35mwhatsnew/3.7[39;49;00m
[01mreading sources... [39;49;00m[ 99%] [35mwhatsnew/3.8[39;49;00m
[01mreading sources... [39;49;00m[100%] [35mwhatsnew/3.9[39;49;00m
[01mreading sources... [39;49;00m[100%] [35mwhatsnew/changelog[39;49;00m
[01mreading sources... [39;49;00m[100%] [35mwhatsnew/index[39;49;00m

[01mlooking for now-outdated files... [39;49;00mnone found
[01mpickling environment... [39;49;00mdone
[01mchecking consistency... [39;49;00m/build/Python-3.14.11/Doc/howto/argparse.rst: document is referenced in multiple toctrees: ['howto/index', 'library/argparse'], selecting: library/argparse <- howto/argparse
done
[01mpreparing documents... [39;49;00mfailed


Versions
========

* Platform:         linux; (Linux-7.3.9-x86_64-with-glibc2.44)
* Python version:   3.14.11 (CPython)
* Sphinx version:   9.2.0
* Docutils version: 0.23.1
* Jinja2 version:   3.1.6
* Pygments version: 2.21.0

Last Messages
=============


    looking for now-outdated files...
    none found
    pickling environment...
    done
    checking consistency...
    /build/Python-3.14.11/Doc/howto/argparse.rst: document is referenced in multiple toctrees: ['howto/index', 'library/argparse'], selecting: library/argparse <- howto/argparse
    done
    preparing documents...
    failed

Loaded Extensions
=================

* sphinx.ext.mathjax (9.2.0)
* alabaster (1.0.0)
* sphinxcontrib.applehelp (2.0.0)
* sphinxcontrib.devhelp (2.0.0)
* sphinxcontrib.htmlhelp (2.1.0)
* sphinxcontrib.serializinghtml (2.0.0)
* sphinxcontrib.qthelp (2.0.0)
* audit_events (2.0)
* availability (1.0)
* c_annotations (1.0)
* changes (1.0)
* glossary_search (1.0)
* grammar_snippet (1.0)
* implementation_detail (1.0)
* issue_role (1.0)
* lexers (1.0)
* misc_news (1.0)
* pydoc_topics (1.0)
* pyspecific (1.0)
* sphinx.ext.coverage (9.2.0)
* sphinx.ext.doctest (9.2.0)
* sphinx.ext.extlinks (9.2.0)
* python_docs_theme (2026.4)

Traceback
=========

    Traceback (most recent call last):
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/cmd/build.py", line 432, in build_main
        app.build(args.force_all, args.filenames)
        ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/application.py", line 442, in build
        self.builder.build_update()
        ~~~~~~~~~~~~~~~~~~~~~~~~~^^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/builders/__init__.py", line 381, in build_update
        self.build(
        ~~~~~~~~~~^
            to_build,
            ^^^^^^^^^
        ...<2 lines>...
            method='update',
            ^^^^^^^^^^^^^^^^
        )
        ^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/builders/__init__.py", line 460, in build
        self.write(docnames, updated_docnames, method)
        ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/builders/__init__.py", line 742, in write
        self.prepare_writing(docnames)
        ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/builders/html/__init__.py", line 434, in prepare_writing
        self.indexer = IndexBuilder(
                       ~~~~~~~~~~~~^
            self.env,
            ^^^^^^^^^
        ...<2 lines>...
            self.config.html_search_scorer,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        )
        ^
      File "/nix/store/7ngv2yaqi9pkjzwlgvr3kbam7wpmd8lk-python3.14-sphinx-9.2.0/lib/python3.14/site-packages/sphinx/search/__init__.py", line 315, in __init__
        with open(scoring, 'rb') as fp:
             ~~~~^^^^^^^^^^^^^^^
    FileNotFoundError: [Errno 2] No such file or directory: 'tools/static/search_scorer.js'


The full traceback has been saved in:
/build/sphinx-err-z5mryuql.log

To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
Please also report this if it was a user error, so that a better error message can be provided next time.
```
### Additional context

I couldn't find a hydra job for the doc output, but the default output builds.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux, i686-windows, riscv64-linux, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/linus/.config/nix/nix.conf:/nix/store/jfrz1bbafdwfylgg83brxqwxiyjrn4h8-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/linus/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/linus/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/linus/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4vlpgf4mjhy2jgm9fpw0pjx513glcvvi-lix-2.95.4/share`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@mweinelt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607579
