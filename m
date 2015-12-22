From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.boost: 1.59 -> 1.60
Date: Tue, 22 Dec 2015 13:44:24 +0000
Message-ID: <11878.c166621655@nixpkgs.nixlore.dev>
In-Reply-To: <11878@nixpkgs.nixlore.dev>
References: <11878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11878#issuecomment-166621655
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not notice any error when I built it. I can find all boost modules I can think of (I did non exhaustively compare against the entire set of boost modules).

``` bash
$ find /nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib -name "*.so.1.60.0"
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_log_setup.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_math_tr1f.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_context.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_regex.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_program_options.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_log.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_atomic.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_coroutine.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_math_c99f.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_python.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_prg_exec_monitor.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_filesystem.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_iostreams.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_signals.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_type_erasure.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_math_c99l.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_locale.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_chrono.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_unit_test_framework.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_math_tr1.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_date_time.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_serialization.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_math_c99.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_random.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_wave.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_graph.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_thread.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_math_tr1l.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_wserialization.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_container.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_timer.so.1.60.0
/nix/store/qjy9ilizqp7qb6ppl3ha5m2kq6pfxscw-boost-1.60.0-lib/lib/libboost_system.so.1.60.0
$ find /nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/ -maxdepth 1 -type d                                            
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/type_erasure
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/regex
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/phoenix
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/type_index
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/move
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/concept_check
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/xpressive
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/ptr_container
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/serialization
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/msm
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/logic
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/pending
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/property_map
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/range
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/program_options
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/bind
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/algorithm
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/functional
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/iostreams
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/multi_array
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/mpl
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/pool
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/math
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/assign
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/thread
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/graph
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/iterator
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/optional
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/preprocessor
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/parameter
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/coroutine2
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/icl
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/multiprecision
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/tr1
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/integer
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/test
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/geometry
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/circular_buffer
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/dynamic_bitset
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/date_time
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/ratio
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/smart_ptr
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/tti
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/variant
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/predef
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/config
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/convert
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/archive
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/heap
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/vmd
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/utility
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/gil
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/function
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/property_tree
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/uuid
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/interprocess
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/system
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/function_types
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/proto
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/format
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/log
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/accumulators
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/fusion
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/sort
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/signals2
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/units
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/numeric
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/io
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/concept
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/context
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/exception
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/timer
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/atomic
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/chrono
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/intrusive
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/core
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/asio
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/local_function
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/align
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/lambda
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/spirit
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/lockfree
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/unordered
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/tuple
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/signals
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/typeof
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/detail
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/compatibility
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/endian
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/coroutine
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/filesystem
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/locale
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/type_traits
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/multi_index
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/statechart
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/mpi
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/bimap
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/polygon
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/flyweight
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/python
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/lexical_cast
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/wave
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/container
/nix/store/k96s4q4msllrvrwwljvfsc7giamjz5s7-boost-1.60.0-dev/include/boost/random
```
