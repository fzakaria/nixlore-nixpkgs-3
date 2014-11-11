From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strongswan needs python for building
Date: Tue, 11 Nov 2014 12:45:09 +0000
Message-ID: <4940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4940
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stroke.conf` is empty. As a result `stroke` plugin is not loaded and there is no `/var/run/charon.ctl` socket.

Relevant part of build log:

```
case "plugins/stroke.opt" in \
*plugins/*) \
        sed \
        -e "s:\@PLUGIN_NAME\@:`basename plugins/stroke.opt .opt`:" \
        ./default.opt | cat - plugins/stroke.opt | \
        : ./format-options.py -f conf -r charon.plugins > ./plugins/stroke.conf \
        ;; \
*) \
        : ./format-options.py -f conf -r charon.plugins plugins/stroke.opt > ./plugins/stroke.conf \
        ;; \
esac

```

There must be **python** instead of **:** before **./format-options.py** ^^^

```
$ find /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon -type f -ls
544273    4 -r--r--r--   1 root     nixbld        130 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/aes.conf
544451    4 -r--r--r--   1 root     nixbld        133 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/pkcs12.conf
544454    4 -r--r--r--   1 root     nixbld        133 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/sshkey.conf
544465    0 -r--r--r--   1 root     nixbld          0 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/stroke.conf
544459    4 -r--r--r--   1 root     nixbld        131 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/cmac.conf
544276    4 -r--r--r--   1 root     nixbld        131 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/sha1.conf
544447    4 -r--r--r--   1 root     nixbld        133 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/pubkey.conf
544458    4 -r--r--r--   1 root     nixbld        131 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/xcbc.conf
544281    4 -r--r--r--   1 root     nixbld        131 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/x509.conf
544467    4 -r--r--r--   1 root     nixbld        297 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/updown.conf
544455    4 -r--r--r--   1 root     nixbld        130 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/pem.conf
544449    4 -r--r--r--   1 root     nixbld        132 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/pkcs7.conf
544456    4 -r--r--r--   1 root     nixbld        135 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/fips-prf.conf
544277    4 -r--r--r--   1 root     nixbld        131 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/sha2.conf
544463    4 -r--r--r--   1 root     nixbld        340 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/resolve.conf
544468    4 -r--r--r--   1 root     nixbld        140 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/xauth-generic.conf
544460    4 -r--r--r--   1 root     nixbld        131 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/hmac.conf
544462    4 -r--r--r--   1 root     nixbld        444 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/kernel-netlink.conf
544446    4 -r--r--r--   1 root     nixbld        138 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/constraints.conf
544280    4 -r--r--r--   1 root     nixbld        132 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/nonce.conf
544285    4 -r--r--r--   1 root     nixbld        137 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/revocation.conf
544275    4 -r--r--r--   1 root     nixbld        130 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/rc2.conf
544453    4 -r--r--r--   1 root     nixbld        133 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/dnskey.conf
544461    4 -r--r--r--   1 root     nixbld        362 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/attr.conf
544466    4 -r--r--r--   1 root     nixbld        221 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/vici.conf
544457    4 -r--r--r--   1 root     nixbld        130 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/gmp.conf
544274    4 -r--r--r--   1 root     nixbld        130 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/des.conf
544448    4 -r--r--r--   1 root     nixbld        132 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/pkcs1.conf
544452    4 -r--r--r--   1 root     nixbld        130 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/pgp.conf
544464    4 -r--r--r--   1 root     nixbld        402 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/socket-default.conf
544450    4 -r--r--r--   1 root     nixbld        132 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/pkcs8.conf
544278    4 -r--r--r--   1 root     nixbld        130 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/md5.conf
544279    4 -r--r--r--   1 root     nixbld        425 Jan  1  1970 /nix/store/ql1x291fij75ka1p07kvh1a43spbi607-strongswan-5.2.0//etc/strongswan.d/charon/random.conf
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4940
