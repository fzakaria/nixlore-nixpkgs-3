From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Mon, 26 Dec 2016 03:30:47 +0000
Message-ID: <21416.c269154850@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269154850
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--cpp_implementation` didn't fix it.

So, I've built 0.28.2 to compare (from 7b1efbf6212b6e111fb999da9b62eeb9d6c15d80), and I've also taken a look at [the 1.1.0 deb package](https://open.mesosphere.com/downloads/mesos/#apache-mesos-1.1.0). Here's how things look:

---
# 0.28.2

    $ ldd /nix/store/4zz1kl5mn3x2jm3j2g6i76h2zg8qdyw1-mesos-0.28.2/lib/libmesos.so
    	linux-vdso.so.1 (0x00007ffd23ad8000)
    	libglog.so.0 => /nix/store/zwqyy940fvdmw3zd25acaglrb3npnhlf-glog-0.3.4/lib/libglog.so.0 (0x00007f5e40fed000)
    	libleveldb.so.1 => /nix/store/id76gqyh6x5rn3rqnm675wvn7vbr59a4-leveldb-1.18/lib/libleveldb.so.1 (0x00007f5e40d90000)
    	libevent_openssl-2.0.so.5 => /nix/store/0c0ak33ijfbvzi7g6y7zc1hab616hdwb-libevent-2.0.22/lib/libevent_openssl-2.0.so.5 (0x00007f5e40b87000)
    	libevent_pthreads-2.0.so.5 => /nix/store/0c0ak33ijfbvzi7g6y7zc1hab616hdwb-libevent-2.0.22/lib/libevent_pthreads-2.0.so.5 (0x00007f5e40984000)
    	libevent-2.0.so.5 => /nix/store/0c0ak33ijfbvzi7g6y7zc1hab616hdwb-libevent-2.0.22/lib/libevent-2.0.so.5 (0x00007f5e4073b000)
    	libnl-idiag-3.so.200 => /nix/store/zdmn563n7jfwrbm6igy13rzgdkqzq01k-libnl-3.2.28/lib/libnl-idiag-3.so.200 (0x00007f5e40532000)
    	libnl-route-3.so.200 => /nix/store/zdmn563n7jfwrbm6igy13rzgdkqzq01k-libnl-3.2.28/lib/libnl-route-3.so.200 (0x00007f5e402c6000)
    	libnl-3.so.200 => /nix/store/zdmn563n7jfwrbm6igy13rzgdkqzq01k-libnl-3.2.28/lib/libnl-3.so.200 (0x00007f5e400a5000)
    	libsasl2.so.3 => /nix/store/4qxrvwlmadxx1a5p0ng6f2ansn7mxmjr-cyrus-sasl-2.1.26/lib/libsasl2.so.3 (0x00007f5e3fe86000)
    	libresolv.so.2 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libresolv.so.2 (0x00007f5e3fc6f000)
    	libsvn_delta-1.so.0 => /nix/store/80247vblljjbipyx8i8kh36996jgbjck-subversion-1.9.4/lib/libsvn_delta-1.so.0 (0x00007f5e3fa5c000)
    	libsvn_subr-1.so.0 => /nix/store/80247vblljjbipyx8i8kh36996jgbjck-subversion-1.9.4/lib/libsvn_subr-1.so.0 (0x00007f5e3f736000)
    	libaprutil-1.so.0 => /nix/store/ar2iwj02cjw8ghx1ssw20p0nbmyhdqh1-apr-util-1.5.4/lib/libaprutil-1.so.0 (0x00007f5e3f50d000)
    	libexpat.so.1 => /nix/store/a6hjv9f55ax12z5n0z3krispalv3j2ca-expat-2.2.0/lib/libexpat.so.1 (0x00007f5e3f2e3000)
    	libsqlite3.so.0 => /nix/store/i2qcxwbfhrj391vw81y9v7yj55dbim0a-sqlite-3.14.1/lib/libsqlite3.so.0 (0x00007f5e3f009000)
    	libapr-1.so.0 => /nix/store/3nfvxxbmz0f451f7sa0mqsmnaa28ya8f-apr-1.5.2/lib/libapr-1.so.0 (0x00007f5e3edd5000)
    	libcrypt.so.1 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libcrypt.so.1 (0x00007f5e3eb9a000)
    	libpthread.so.0 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libpthread.so.0 (0x00007f5e3e97d000)
    	libdl.so.2 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libdl.so.2 (0x00007f5e3e779000)
    	libcurl.so.4 => /nix/store/4sflsm2kyizsrzvlppnwvmx2xw6qik2r-curl-7.50.1/lib/libcurl.so.4 (0x00007f5e3e506000)
    	libnghttp2.so.14 => /nix/store/3dawp2fn8xxhcy6l0hpzbgkc97azk67p-nghttp2-1.10.0-lib/lib/libnghttp2.so.14 (0x00007f5e3e2df000)
    	libssh2.so.1 => /nix/store/y1nvndkrbvj6j8rc7kx1yq8rsj49yiy5-libssh2-1.7.0/lib/libssh2.so.1 (0x00007f5e3e0b1000)
    	libssl.so.1.0.0 => /nix/store/c2wywcsblyyiakx86mllygs23j2kkkhh-openssl-1.0.2h/lib/libssl.so.1.0.0 (0x00007f5e3de43000)
    	libcrypto.so.1.0.0 => /nix/store/c2wywcsblyyiakx86mllygs23j2kkkhh-openssl-1.0.2h/lib/libcrypto.so.1.0.0 (0x00007f5e3da08000)
    	libz.so.1 => /nix/store/yira0ix6cn5jd4h9g0rb70507yvdyksd-zlib-1.2.8/lib/libz.so.1 (0x00007f5e3d7f2000)
    	librt.so.1 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/librt.so.1 (0x00007f5e3d5ea000)
    	libstdc++.so.6 => /nix/store/cyxaswkikapsyl2ls8plf0nbbkhfaf8i-gcc-5.4.0-lib/lib/../lib64/libstdc++.so.6 (0x00007f5e3d270000)
    	libm.so.6 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libm.so.6 (0x00007f5e3cf6b000)
    	libc.so.6 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libc.so.6 (0x00007f5e3cbcd000)
    	/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib64/ld-linux-x86-64.so.2 (0x000055c5bf0f6000)
    	libgcc_s.so.1 => /nix/store/cyxaswkikapsyl2ls8plf0nbbkhfaf8i-gcc-5.4.0-lib/lib/../lib64/libgcc_s.so.1 (0x00007f5e3c9b6000)
    
    $ ldd /nix/store/4zz1kl5mn3x2jm3j2g6i76h2zg8qdyw1-mesos-0.28.2/lib/python2.7/site-packages/mesos/native/_mesos.so
    	linux-vdso.so.1 (0x00007ffe92fc3000)
    	libgcc_s.so.1 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libgcc_s.so.1 (0x00007f09f612c000)
    	libleveldb.so.1 => /nix/store/id76gqyh6x5rn3rqnm675wvn7vbr59a4-leveldb-1.18/lib/libleveldb.so.1 (0x00007f09f5ecf000)
    	libglog.so.0 => /nix/store/zwqyy940fvdmw3zd25acaglrb3npnhlf-glog-0.3.4/lib/libglog.so.0 (0x00007f09f5c9e000)
    	libpython2.7.so.1.0 => /nix/store/mq23lfyirlkp4qw3493vc1n3z9zgkx3x-python-2.7.12/lib/libpython2.7.so.1.0 (0x00007f09f58c0000)
    	libevent_openssl-2.0.so.5 => /nix/store/0c0ak33ijfbvzi7g6y7zc1hab616hdwb-libevent-2.0.22/lib/libevent_openssl-2.0.so.5 (0x00007f09f56b9000)
    	libcrypto.so.1.0.0 => /nix/store/c2wywcsblyyiakx86mllygs23j2kkkhh-openssl-1.0.2h/lib/libcrypto.so.1.0.0 (0x00007f09f527e000)
    	libssl.so.1.0.0 => /nix/store/c2wywcsblyyiakx86mllygs23j2kkkhh-openssl-1.0.2h/lib/libssl.so.1.0.0 (0x00007f09f5010000)
    	libevent_pthreads-2.0.so.5 => /nix/store/0c0ak33ijfbvzi7g6y7zc1hab616hdwb-libevent-2.0.22/lib/libevent_pthreads-2.0.so.5(0x00007f09f4e0d000)
    	libevent-2.0.so.5 => /nix/store/0c0ak33ijfbvzi7g6y7zc1hab616hdwb-libevent-2.0.22/lib/libevent-2.0.so.5 (0x00007f09f4bc2000)
    	libnl-idiag-3.so.200 => /nix/store/zdmn563n7jfwrbm6igy13rzgdkqzq01k-libnl-3.2.28/lib/libnl-idiag-3.so.200 (0x00007f09f49b9000)
    	libnl-route-3.so.200 => /nix/store/zdmn563n7jfwrbm6igy13rzgdkqzq01k-libnl-3.2.28/lib/libnl-route-3.so.200 (0x00007f09f474d000)
    	libnl-3.so.200 => /nix/store/zdmn563n7jfwrbm6igy13rzgdkqzq01k-libnl-3.2.28/lib/libnl-3.so.200 (0x00007f09f452c000)
    	libsasl2.so.3 => /nix/store/4qxrvwlmadxx1a5p0ng6f2ansn7mxmjr-cyrus-sasl-2.1.26/lib/libsasl2.so.3 (0x00007f09f430f000)
    	libsvn_delta-1.so.0 => /nix/store/80247vblljjbipyx8i8kh36996jgbjck-subversion-1.9.4/lib/libsvn_delta-1.so.0 (0x00007f09f40fc000)
    	libsvn_subr-1.so.0 => /nix/store/80247vblljjbipyx8i8kh36996jgbjck-subversion-1.9.4/lib/libsvn_subr-1.so.0 (0x00007f09f3dd4000)
    	libapr-1.so.0 => /nix/store/3nfvxxbmz0f451f7sa0mqsmnaa28ya8f-apr-1.5.2/lib/libapr-1.so.0 (0x00007f09f3ba0000)
    	libcurl.so.4 => /nix/store/4sflsm2kyizsrzvlppnwvmx2xw6qik2r-curl-7.50.1/lib/libcurl.so.4 (0x00007f09f392d000)
    	libz.so.1 => /nix/store/yira0ix6cn5jd4h9g0rb70507yvdyksd-zlib-1.2.8/lib/libz.so.1 (0x00007f09f3717000)
    	librt.so.1 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/librt.so.1 (0x00007f09f350f000)
    	libstdc++.so.6 => /nix/store/cyxaswkikapsyl2ls8plf0nbbkhfaf8i-gcc-5.4.0-lib/lib/libstdc++.so.6 (0x00007f09f3197000)
    	libm.so.6 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libm.so.6 (0x00007f09f2e90000)
    	libpthread.so.0 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libpthread.so.0 (0x00007f09f2c73000)
    	libc.so.6 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libc.so.6 (0x00007f09f28d5000)
    	/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib64/ld-linux-x86-64.so.2 (0x00005569a8ea1000)
    	libdl.so.2 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libdl.so.2 (0x00007f09f26d1000)
    	libutil.so.1 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libutil.so.1 (0x00007f09f24ce000)
    	libresolv.so.2 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libresolv.so.2 (0x00007f09f22b5000)
    	libsqlite3.so.0 => /nix/store/i2qcxwbfhrj391vw81y9v7yj55dbim0a-sqlite-3.14.1/lib/libsqlite3.so.0 (0x00007f09f1fdd000)
    	libaprutil-1.so.0 => /nix/store/ar2iwj02cjw8ghx1ssw20p0nbmyhdqh1-apr-util-1.5.4/lib/libaprutil-1.so.0 (0x00007f09f1db4000)
    	libexpat.so.1 => /nix/store/a6hjv9f55ax12z5n0z3krispalv3j2ca-expat-2.2.0/lib/libexpat.so.1 (0x00007f09f1b8a000)
    	libcrypt.so.1 => /nix/store/78sry5bqg60qx4cqqdfficbxshaj9adf-glibc-2.24/lib/libcrypt.so.1 (0x00007f09f194f000)
    	libnghttp2.so.14 => /nix/store/3dawp2fn8xxhcy6l0hpzbgkc97azk67p-nghttp2-1.10.0-lib/lib/libnghttp2.so.14 (0x00007f09f1728000)
    	libssh2.so.1 => /nix/store/y1nvndkrbvj6j8rc7kx1yq8rsj49yiy5-libssh2-1.7.0/lib/libssh2.so.1 (0x00007f09f14fa000)

# 1.1.0 (NixOS)

    $ ldd /nix/store/irwmx4jyvmb1c3i4xykvnbb86ynkvjvq-mesos-1.0.1/lib/libmesos.so
    	linux-vdso.so.1 (0x00007fff0758a000)
    	libleveldb.so.1 => /nix/store/5h0wizsa981hd95agkcw1v0y48qm1h53-leveldb-1.18/lib/libleveldb.so.1 (0x00007f75f1f86000)
    	libglog.so.0 => /nix/store/909z52mhyilscwn244mzpk80042r31mr-glog-0.3.4/lib/libglog.so.0 (0x00007f75f1d55000)
    	libprotobuf.so.9 => /nix/store/sa55q8vm5d3wlq1844ywl4dggivm49rm-protobuf-2.6.1-lib/lib/libprotobuf.so.9 (0x00007f75f1a47000)
    	libsvn_delta-1.so.0 => /nix/store/jmjk5wi9fr7sa1pdxhdjhnk23r2rs0ws-subversion-1.9.5/lib/libsvn_delta-1.so.0 (0x00007f75f1834000)
    	libsvn_subr-1.so.0 => /nix/store/jmjk5wi9fr7sa1pdxhdjhnk23r2rs0ws-subversion-1.9.5/lib/libsvn_subr-1.so.0 (0x00007f75f150d000)
    	libaprutil-1.so.0 => /nix/store/4q7pr0yg58j1hpk16ggz03nxdpi1v7k0-apr-util-1.5.4/lib/libaprutil-1.so.0 (0x00007f75f12e4000)
    	libexpat.so.1 => /nix/store/2nvsa2m6ss08f7kz4wi26dp43x6gvav3-expat-2.2.0/lib/libexpat.so.1 (0x00007f75f10ba000)
    	libsqlite3.so.0 => /nix/store/9fqd4xnrf7cxx0k4384hmjr2pcfr41l9-sqlite-3.15.2/lib/libsqlite3.so.0 (0x00007f75f0dbb000)
    	libevent_openssl-2.0.so.5 => /nix/store/irimhimk9plpwsnmrw1dcj910xmnpd3g-libevent-2.0.22/lib/libevent_openssl-2.0.so.5 (0x00007f75f0bb4000)
    	libsasl2.so.3 => /nix/store/np3nl0ykvci9p4kqkvi6nhrbdm1bjkx6-cyrus-sasl-2.5.10/lib/libsasl2.so.3 (0x00007f75f0997000)
    	libresolv.so.2 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libresolv.so.2 (0x00007f75f0780000)
    	libnl-idiag-3.so.200 => /nix/store/5jwn7g9fbzn9nmvns1y3r04ivpvwbwww-libnl-3.2.28/lib/libnl-idiag-3.so.200 (0x00007f75f0577000)
    	libnl-route-3.so.200 => /nix/store/5jwn7g9fbzn9nmvns1y3r04ivpvwbwww-libnl-3.2.28/lib/libnl-route-3.so.200 (0x00007f75f030b000)
    	libnl-3.so.200 => /nix/store/5jwn7g9fbzn9nmvns1y3r04ivpvwbwww-libnl-3.2.28/lib/libnl-3.so.200 (0x00007f75f00e8000)
    	libevent_pthreads-2.0.so.5 => /nix/store/irimhimk9plpwsnmrw1dcj910xmnpd3g-libevent-2.0.22/lib/libevent_pthreads-2.0.so.5 (0x00007f75efee5000)
    	libevent-2.0.so.5 => /nix/store/irimhimk9plpwsnmrw1dcj910xmnpd3g-libevent-2.0.22/lib/libevent-2.0.so.5 (0x00007f75efc9c000)
    	libcurl.so.4 => /nix/store/jic3d80c119cxkqdh62q5rq4cni2jjdb-curl-7.51.0/lib/libcurl.so.4 (0x00007f75efa28000)
    	libnghttp2.so.14 => /nix/store/yizk9gj1ivjz56hciikapg614ldj2jdz-nghttp2-1.17.0-lib/lib/libnghttp2.so.14 (0x00007f75ef802000)
    	libssh2.so.1 => /nix/store/dbqc46f5pyi8qh274d619ca90fdqxwf6-libssh2-1.7.0/lib/libssh2.so.1 (0x00007f75ef5d4000)
    	libssl.so.1.0.0 => /nix/store/f7vp024rwfnmzm17p3c6ji3zc79a5vyr-openssl-1.0.2j/lib/libssl.so.1.0.0 (0x00007f75ef364000)
    	libcrypto.so.1.0.0 => /nix/store/f7vp024rwfnmzm17p3c6ji3zc79a5vyr-openssl-1.0.2j/lib/libcrypto.so.1.0.0 (0x00007f75eef28000)
    	libapr-1.so.0 => /nix/store/8b380pg44z2da1kl76xb777n1gm3rnv2-apr-1.5.2/lib/libapr-1.so.0 (0x00007f75eecf4000)
    	libcrypt.so.1 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libcrypt.so.1 (0x00007f75eeab9000)
    	libpthread.so.0 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libpthread.so.0 (0x00007f75ee89c000)
    	libdl.so.2 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libdl.so.2 (0x00007f75ee698000)
    	libz.so.1 => /nix/store/nlvp2f6p41k0bf3ymqkmsg2llqm19xwp-zlib-1.2.8/lib/libz.so.1 (0x00007f75ee480000)
    	librt.so.1 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/librt.so.1 (0x00007f75ee278000)
    	libstdc++.so.6 => /nix/store/h9nfcpcmnax1pi2lz897irbk822833vq-gcc-5.4.0-lib/lib/../lib64/libstdc++.so.6 (0x00007f75edf00000)
    	libm.so.6 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libm.so.6 (0x00007f75edbfb000)
    	libc.so.6 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libc.so.6 (0x00007f75ed85d000)
    	/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib64/ld-linux-x86-64.so.2 (0x0000559bf471d000)
    	libgcc_s.so.1 => /nix/store/h9nfcpcmnax1pi2lz897irbk822833vq-gcc-5.4.0-lib/lib/../lib64/libgcc_s.so.1 (0x00007f75ed646000)
    
    $ ldd /nix/store/irwmx4jyvmb1c3i4xykvnbb86ynkvjvq-mesos-1.0.1/lib/python2.7/site-packages/mesos/executor/_executor.so
    	linux-vdso.so.1 (0x00007ffe8f528000)
    	libgcc_s.so.1 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libgcc_s.so.1 (0x00007fbc1d396000)
    	libleveldb.so.1 => /nix/store/5h0wizsa981hd95agkcw1v0y48qm1h53-leveldb-1.18/lib/libleveldb.so.1 (0x00007fbc1d139000)
    	libglog.so.0 => /nix/store/909z52mhyilscwn244mzpk80042r31mr-glog-0.3.4/lib/libglog.so.0 (0x00007fbc1cf0a000)
    	libprotobuf.so.9 => /nix/store/sa55q8vm5d3wlq1844ywl4dggivm49rm-protobuf-2.6.1-lib/lib/libprotobuf.so.9 (0x00007fbc1cbfa000)
    	libpython2.7.so.1.0 => /nix/store/q45sl6xg6ah6896v0f1nyvbixss5j9y6-python-2.7.13/lib/libpython2.7.so.1.0 (0x00007fbc1c81a000)
    	libz.so.1 => /nix/store/nlvp2f6p41k0bf3ymqkmsg2llqm19xwp-zlib-1.2.8/lib/libz.so.1 (0x00007fbc1c604000)
    	libevent_openssl-2.0.so.5 => /nix/store/irimhimk9plpwsnmrw1dcj910xmnpd3g-libevent-2.0.22/lib/libevent_openssl-2.0.so.5 (0x00007fbc1c3fd000)
    	libcrypto.so.1.0.0 => /nix/store/f7vp024rwfnmzm17p3c6ji3zc79a5vyr-openssl-1.0.2j/lib/libcrypto.so.1.0.0 (0x00007fbc1bfc1000)
    	libssl.so.1.0.0 => /nix/store/f7vp024rwfnmzm17p3c6ji3zc79a5vyr-openssl-1.0.2j/lib/libssl.so.1.0.0 (0x00007fbc1bd53000)
    	libevent_pthreads-2.0.so.5 => /nix/store/irimhimk9plpwsnmrw1dcj910xmnpd3g-libevent-2.0.22/lib/libevent_pthreads-2.0.so.5 (0x00007fbc1bb4e000)
    	libevent-2.0.so.5 => /nix/store/irimhimk9plpwsnmrw1dcj910xmnpd3g-libevent-2.0.22/lib/libevent-2.0.so.5 (0x00007fbc1b905000)
    	librt.so.1 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/librt.so.1 (0x00007fbc1b6fd000)
    	libstdc++.so.6 => /nix/store/h9nfcpcmnax1pi2lz897irbk822833vq-gcc-5.4.0-lib/lib/libstdc++.so.6 (0x00007fbc1b385000)
    	libm.so.6 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libm.so.6 (0x00007fbc1b080000)
    	libpthread.so.0 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libpthread.so.0 (0x00007fbc1ae63000)
    	libc.so.6 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libc.so.6 (0x00007fbc1aac3000)
    	/nix/store/hwbvmr4imiyi5ziq6v2snynr7zf022b5-glibc-2.24/lib64/ld-linux-x86-64.so.2 (0x000056087d735000)
    	libdl.so.2 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libdl.so.2 (0x00007fbc1a8bf000)
    	libutil.so.1 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libutil.so.1 (0x00007fbc1a6bc000)

# 1.1.0 (deb pkg)

    $ ldd ./usr/lib/libmesos.so
    	linux-vdso.so.1 (0x00007fffebbd4000)
    	libpthread.so.0 => /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libpthread.so.0 (0x00007effddd4b000)
    	libsvn_delta-1.so.1 => not found
    	libsvn_subr-1.so.1 => not found
    	libevent_openssl-2.0.so.5 => not found
    	libcrypto.so.1.0.0 => not found
    	libssl.so.1.0.0 => not found
    	libsasl2.so.2 => not found
    	libevent_pthreads-2.0.so.5 => not found
    	libevent-2.0.so.5 => not found
    	libcurl.so.4 => not found
    	libapr-1.so.0 => not found
    	libz.so.1 => not found
    	librt.so.1 => /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/librt.so.1 (0x00007effddb3f000)
    	libstdc++.so.6 => not found
    	libm.so.6 => /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libm.so.6 (0x00007effdd83a000)
    	libc.so.6 => /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libc.so.6 (0x00007effdd49c000)
    	/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib64/ld-linux-x86-64.so.2 (0x000056161b403000)
    	libgcc_s.so.1 => /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libgcc_s.so.1 (0x00007effdd286000)
    
    $ ldd ./usr/lib/python2.7/site-packages/mesos/executor/_executor.so
    	linux-vdso.so.1 (0x00007fff553fc000)
    	libz.so.1 => not found
    	libevent_openssl-2.0.so.5 => not found
    	libcrypto.so.1.0.0 => not found
    	libssl.so.1.0.0 => not found
    	libevent_pthreads-2.0.so.5 => not found
    	libevent-2.0.so.5 => not found
    	librt.so.1 => /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/librt.so.1 (0x00007fa8e29a9000)
    	libstdc++.so.6 => not found
    	libm.so.6 => /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libm.so.6 (0x00007fa8e26a4000)
    	libgcc_s.so.1 => /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libgcc_s.so.1 (0x00007fa8e248e000)
    	libpthread.so.0 => /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libpthread.so.0 (0x00007fa8e2271000)
    	libc.so.6 => /nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib/libc.so.6 (0x00007fa8e1ed1000)
    	/nix/store/6fix3zqpnahyml8zp2sxi2rwan55rgb8-glibc-2.24/lib64/ld-linux-x86-64.so.2 (0x000055c821099000)

---

One thing that stands out is that in both the 0.28.2 package and the debian package of 1.1.0: libprotobuf is statically linked.

I suspect this is due to telling the mesos build system to use our package of protobuf, as opposed to using the bundled version. I'll see if building with the bundled version resolves things, and if that works, I'll see if I can write a patch to have mesos always statically link the lib (and then I'll see if I can upstream that patch).
