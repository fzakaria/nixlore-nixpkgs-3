From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.0 -> 1.7.1
Date: Mon, 07 May 2018 04:23:52 +0000
Message-ID: <40060.c386953899@nixpkgs.nixlore.dev>
In-Reply-To: <40060@nixpkgs.nixlore.dev>
References: <40060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40060#issuecomment-386953899
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40060&attempt_id=d8458b04-8e4f-48ca-a292-aac6eeb294b8)

Attempted: unbound

Partial log (click to expand)
```
./libtool --tag=CC --mode=compile gcc -I.  -I/nix/store/m82m3138mvn95579j3r0whzv97lmnf3k-nettle-3.4-dev/include/nettle -I/nix/store/ciqbd7m9s838vn694bw2z5lfkysr5927-libevent-2.1.8-dev/include -I/nix/store/pcmgmx96pzg9swjmaplq76yk8635pqyb-expat-2.2.5-dev/include -g -O2 -flto -fPIE -pthread  -o arc4_lock.lo -c compat/arc4_lock.c
libtool: compile:  gcc -I. -I/nix/store/m82m3138mvn95579j3r0whzv97lmnf3k-nettle-3.4-dev/include/nettle -I/nix/store/ciqbd7m9s838vn694bw2z5lfkysr5927-libevent-2.1.8-dev/include -I/nix/store/pcmgmx96pzg9swjmaplq76yk8635pqyb-expat-2.2.5-dev/include -g -O2 -flto -pthread -c compat/arc4_lock.c  -fPIC -DPIC -o .libs/arc4_lock.o
./libtool --tag=CC --mode=link gcc -R/nix/store/m82m3138mvn95579j3r0whzv97lmnf3k-nettle-3.4-dev/lib -R/nix/store/ciqbd7m9s838vn694bw2z5lfkysr5927-libevent-2.1.8-dev/lib -I.  -I/nix/store/m82m3138mvn95579j3r0whzv97lmnf3k-nettle-3.4-dev/include/nettle -I/nix/store/ciqbd7m9s838vn694bw2z5lfkysr5927-libevent-2.1.8-dev/include -I/nix/store/pcmgmx96pzg9swjmaplq76yk8635pqyb-expat-2.2.5-dev/include -g -O2 -flto -fPIE -pthread -pie -Wl,-z,relro,-z,now -L/nix/store/m82m3138mvn95579j3r0whzv97lmnf3k-nettle-3.4-dev/lib -L/nix/store/ciqbd7m9s838vn694bw2z5lfkysr5927-libevent-2.1.8-dev/lib -L/nix/store/pcmgmx96pzg9swjmaplq76yk8635pqyb-expat-2.2.5-dev/lib -version-info 7:9:5 -no-undefined -export-symbols ./libunbound/ubsyms.def -o libunbound.la context.lo libunbound.lo libworker.lo ub_event_pluggable.lo dns.lo infra.lo rrset.lo dname.lo msgencode.lo as112.lo msgparse.lo msgreply.lo packed_rrset.lo iterator.lo iter_delegpt.lo iter_donotq.lo iter_fwd.lo iter_hints.lo iter_priv.lo iter_resptype.lo iter_scrub.lo iter_utils.lo localzone.lo mesh.lo modstack.lo view.lo outbound_list.lo alloc.lo config_file.lo configlexer.lo configparser.lo fptr_wlist.lo locks.lo log.lo mini_event.lo module.lo net_help.lo random.lo rbtree.lo regional.lo rtt.lo dnstree.lo lookup3.lo lruhash.lo slabhash.lo timehist.lo tube.lo winsock_event.lo autotrust.lo val_anchor.lo validator.lo val_kcache.lo val_kentry.lo val_neg.lo val_nsec3.lo val_nsec.lo val_secalgo.lo val_sigcrypt.lo val_utils.lo dns64.lo cachedb.lo redis.lo authzone.lo       respip.lo netevent.lo listen_dnsport.lo outside_network.lo keyraw.lo sbuffer.lo wire2str.lo parse.lo parseutil.lo rrdef.lo str2wire.lo strlcat.lo strlcpy.lo arc4random.lo arc4random_uniform.lo explicit_bzero.lo arc4_lock.lo -rpath /nix/store/j65ll4wnpfimz45p20n97ra9895vv9jg-unbound-1.7.1-lib/lib  -levent  -lhogweed -lnettle -lgmp
libtool: link: rm -fr  .libs/libunbound.la .libs/libunbound.lai .libs/libunbound.so .libs/libunbound.so.2 .libs/libunbound.so.2.5.9 .libs/libunbound.ver
libtool: link: echo "{ global:" > .libs/libunbound.ver
libtool: link:  cat ./libunbound/ubsyms.def | sed -e "s/\(.*\)/\1;/" >> .libs/libunbound.ver
libtool: link:  echo "local: *; };" >> .libs/libunbound.ver
libtool: link:  gcc -shared  -fPIC -DPIC  .libs/context.o .libs/libunbound.o .libs/libworker.o .libs/ub_event_pluggable.o .libs/dns.o .libs/infra.o .libs/rrset.o .libs/dname.o .libs/msgencode.o .libs/as112.o .libs/msgparse.o .libs/msgreply.o .libs/packed_rrset.o .libs/iterator.o .libs/iter_delegpt.o .libs/iter_donotq.o .libs/iter_fwd.o .libs/iter_hints.o .libs/iter_priv.o .libs/iter_resptype.o .libs/iter_scrub.o .libs/iter_utils.o .libs/localzone.o .libs/mesh.o .libs/modstack.o .libs/view.o .libs/outbound_list.o .libs/alloc.o .libs/config_file.o .libs/configlexer.o .libs/configparser.o .libs/fptr_wlist.o .libs/locks.o .libs/log.o .libs/mini_event.o .libs/module.o .libs/net_help.o .libs/random.o .libs/rbtree.o .libs/regional.o .libs/rtt.o .libs/dnstree.o .libs/lookup3.o .libs/lruhash.o .libs/slabhash.o .libs/timehist.o .libs/tube.o .libs/winsock_event.o .libs/autotrust.o .libs/val_anchor.o .libs/validator.o .libs/val_kcache.o .libs/val_kentry.o .libs/val_neg.o .libs/val_nsec3.o .libs/val_nsec.o .libs/val_secalgo.o .libs/val_sigcrypt.o .libs/val_utils.o .libs/dns64.o .libs/cachedb.o .libs/redis.o .libs/authzone.o .libs/respip.o .libs/netevent.o .libs/listen_dnsport.o .libs/outside_network.o .libs/keyraw.o .libs/sbuffer.o .libs/wire2str.o .libs/parse.o .libs/parseutil.o .libs/rrdef.o .libs/str2wire.o .libs/strlcat.o .libs/strlcpy.o .libs/arc4random.o .libs/arc4random_uniform.o .libs/explicit_bzero.o .libs/arc4_lock.o   -Wl,-rpath -Wl,/nix/store/m82m3138mvn95579j3r0whzv97lmnf3k-nettle-3.4-dev/lib -Wl,-rpath -Wl,/nix/store/ciqbd7m9s838vn694bw2z5lfkysr5927-libevent-2.1.8-dev/lib -L/nix/store/m82m3138mvn95579j3r0whzv97lmnf3k-nettle-3.4-dev/lib -L/nix/store/ciqbd7m9s838vn694bw2z5lfkysr5927-libevent-2.1.8-dev/lib -L/nix/store/pcmgmx96pzg9swjmaplq76yk8635pqyb-expat-2.2.5-dev/lib -levent -lhogweed -lnettle -lgmp  -g -O2 -flto -pthread -Wl,-z -Wl,relro -Wl,-z -Wl,now   -pthread -Wl,-soname -Wl,libunbound.so.2 -Wl,-version-script -Wl,.libs/libunbound.ver -o .libs/libunbound.so.2.5.9
building of '/nix/store/48cagf5mxvnia38kwqzq1assg34ij1hl-unbound-1.7.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/48cagf5mxvnia38kwqzq1assg34ij1hl-unbound-1.7.1.drv' failed
```
