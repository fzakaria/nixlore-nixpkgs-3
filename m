From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSL peer certificate or SSH remote key was not OK (60)
Date: Thu, 10 Oct 2019 22:33:29 +0000
Message-ID: <70939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70939
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I get SSL peer certificate error from cache.nixos.org when running e.g `nix-channel --update` or `nix-build`.
*Update*: The root user is unaffected. So e.g. this command works:
```
$ sudo HOME=/root NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt /nix/store/6chjfy4j6hjwj5f8zcbbdg02i21x1qsi-nix-2.3.1/bin/nix-channel --update nixpkgs
```
but not
```
$ NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt /nix/store/6chjfy4j6hjwj5f8zcbbdg02i21x1qsi-nix-2.3.1/bin/nix-channel --update nixpkgs
```
**To Reproduce**
Steps to reproduce the behavior:
Installed Nix 2.3.1 (multiuser) on a CentOS 7.4. (`Linux localhost.localdomain 3.10.0-957.21.3.el7.x86_64 #1 SMP Tue Jun 18 16:35:19 UTC 2019 x86_64 x86_64 x86_64 GNU/Linux`) and sandboxing enabled). I first ran into the issue when I was adding the nixos-19.09 channel as follows:
```sh
$ nix-channel --list
$ nix-channel --add https://nixos.org/channels/nixos-19.09-small nixos
$ nix-channel --update
unpacking channels...
warning: unable to download 'https://cache.nixos.org/rmqq4vmhf9kv4gc9g3x2rg488zyvgkqx.narinfo': SSL peer certificate or SSH remote key was not OK (60); retrying in 315 ms
...
error: unable to download 'https://cache.nixos.org/rmqq4vmhf9kv4gc9g3x2rg488zyvgkqx.narinfo': SSL peer certificate or SSH remote key was not OK (60)
error: program '/nix/store/6chjfy4j6hjwj5f8zcbbdg02i21x1qsi-nix-2.3.1/bin/nix-env' failed with exit code 1
```
Using `nix-prefetch-url` does not result in this error, which makes me think it might not the same as reported in #67540 or #67210 (or does `nix-prefetch-url` does something materially different?):
```sh
$ nix-prefetch-url https://cache.nixos.org/rmqq4vmhf9kv4gc9g3x2rg488zyvgkqx.narinfo
[0.0 MiB DL]
error: unable to download 'https://cache.nixos.org/rmqq4vmhf9kv4gc9g3x2rg488zyvgkqx.narinfo': HTTP error 404
```
Same error with `nix-build -A curl` using nixpkgs-19.09 release:
```sh
$ cd nixpkgs-19.09
$ nix-build -A curl
nix-build -A curl
warning: unable to download 'https://cache.nixos.org/4c4pi48ixfizi96arhh0dii91bg2ccb6.narinfo': SSL peer certificate or SSH remote key was not OK (60); retrying in 264 ms
warning: unable to download 'https://cache.nixos.org/4c4pi48ixfizi96arhh0dii91bg2ccb6.narinfo': SSL peer certificate or SSH remote key was not OK (60); retrying in 603 ms
warning: unable to download 'https://cache.nixos.org/4c4pi48ixfizi96arhh0dii91bg2ccb6.narinfo': SSL peer certificate or SSH remote key was not OK (60); retrying in 1274 ms
warning: unable to download 'https://cache.nixos.org/4c4pi48ixfizi96arhh0dii91bg2ccb6.narinfo': SSL peer certificate or SSH remote key was not OK (60); retrying in 2714 ms
error: unable to download 'https://cache.nixos.org/4c4pi48ixfizi96arhh0dii91bg2ccb6.narinfo': SSL peer certificate or SSH remote key was not OK (60)

```
**Expected behavior**
No SSL error.

**Additional context**
Since I can't build or download anything from Nix I can't compare e.g. output from `openssl s_client -connect cache.nixos.org:443` vs the system provided openssl, which works and output included here for reference:
```sh
$ /usr/bin/openssl s_client -connect cache.nixos.org:443
CONNECTED(00000003)
depth=2 C = BE, O = GlobalSign nv-sa, OU = Root CA, CN = GlobalSign Root CA
verify return:1
depth=1 C = BE, O = GlobalSign nv-sa, CN = GlobalSign Organization Validation CA - SHA256 - G2
verify return:1
depth=0 C = US, ST = California, L = San Francisco, O = "Fastly, Inc.", CN = e.sni.fastly.net
verify return:1
---
Certificate chain
 0 s:/C=US/ST=California/L=San Francisco/O=Fastly, Inc./CN=e.sni.fastly.net
   i:/C=BE/O=GlobalSign nv-sa/CN=GlobalSign Organization Validation CA - SHA256 - G2
 1 s:/C=BE/O=GlobalSign nv-sa/CN=GlobalSign Organization Validation CA - SHA256 - G2
   i:/C=BE/O=GlobalSign nv-sa/OU=Root CA/CN=GlobalSign Root CA
---
<snip...>
SSL handshake has read 3133 bytes and written 415 bytes
---
New, TLSv1/SSLv3, Cipher is ECDHE-RSA-AES128-GCM-SHA256
Server public key is 2048 bit
Secure Renegotiation IS supported
Compression: NONE
Expansion: NONE
No ALPN negotiated
SSL-Session:
    Protocol  : TLSv1.2
    Cipher    : ECDHE-RSA-AES128-GCM-SHA256
    Session-ID: 8B567546BFCDBCF10AA7A535DF9D120CB8E6CF9E1C0D0A52780823034997FDCA
    Session-ID-ctx:
    Master-Key: 0CCA59BA683AC5083CFC41187CA241CF0D144A8A47F080DA59408E1BEFB6A01BC0B4BF8487AB1AF611C711535B484EF3
    Key-Arg   : None
    Krb5 Principal: None
    PSK identity: None
    PSK identity hint: None
    TLS session ticket lifetime hint: 7200 (seconds)
    TLS session ticket:
    0000 - 2a 16 b7 2c 4d 7a 22 5d-91 57 4d 22 8b 06 f9 13   *..,Mz"].WM"....
    0010 - 0f 85 ad d1 fa d9 5c 1d-2c c6 b8 2b 74 56 52 f6   ......\.,..+tVR.
    0020 - 52 55 f9 e5 08 eb 75 78-4c d8 03 be 72 76 d9 0d   RU....uxL...rv..
    0030 - 98 07 2c 63 80 51 0a 24-f1 10 41 4f 7e c3 70 05   ..,c.Q.$..AO~.p.
    0040 - 40 5c 3d d2 d5 7a c4 0e-87 0a f4 8e 9c b0 be 3f   @\=..z.........?
    0050 - ad 90 ce 63 6c 3e e2 bf-ed 36 bf ae b6 20 c2 74   ...cl>...6... .t
    0060 - c9 19 42 ec 5c d4 b4 2c-55 ec 81 50 f2 fd 94 1c   ..B.\..,U..P....
    0070 - 4e dc 35 1b c7 21 c0 49-40 f1 ba 30 e0 34 13 64   N.5..!.I@..0.4.d
    0080 - 1e 4d 96 d7 86 4f 9b 3a-4a f3 58 17 45 f0 b9 32   .M...O.:J.X.E..2
    0090 - 4e 52 69 26 c4 0b 7b 1e-fe 6e e5 94 82 6d ab 64   NRi&..{..n...m.d

    Start Time: 1570745404
    Timeout   : 300 (sec)
    Verify return code: 0 (ok)
---
```
I get the same result when disabling ipv6 with
```sh
$ echo 1 > /proc/sys/net/ipv6/conf/all/disable_ipv6
```
I'm inside a corporate network at the moment which may have some side effects. Although since I can `openssl s_client` and curl that url using the CentOS or Anaconda curl without problems it doesn't seem likely to be the network playing tricks:
```sh
$ /usr/bin/curl --version
curl 7.29.0 (x86_64-redhat-linux-gnu) libcurl/7.29.0 NSS/3.28.4 zlib/1.2.7 libidn/1.28 libssh2/1.4.3
Protocols: dict file ftp ftps gopher http https imap imaps ldap ldaps pop3 pop3s rtsp scp sftp smtp smtps telnet tftp
Features: AsynchDNS GSS-Negotiate IDN IPv6 Largefile NTLM NTLM_WB SSL libz unix-sockets
$ /usr/bin/curl https://cache.nixos.org/rmqq4vmhf9kv4gc9g3x2rg488zyvgkqx.narinfo
404
$ /opt/anaconda3/bin/curl --version
curl 7.61.0 (x86_64-conda_cos6-linux-gnu) libcurl/7.61.0 OpenSSL/1.0.2s zlib/1.2.11
Release-Date: 2018-07-11
Protocols: dict file ftp ftps gopher http https imap imaps pop3 pop3s rtsp smb smbs smtp smtps telnet tftp
Features: AsynchDNS IPv6 Largefile NTLM NTLM_WB SSL libz TLS-SRP UnixSockets HTTPS-proxy

$ /opt/anaconda3/bin/curl https://cache.nixos.org/rmqq4vmhf9kv4gc9g3x2rg488zyvgkqx.narinfo
404
```
The result of the https://cache.nixos.org/ diagnostics script: http://ix.io/1YgA (executed with system tools as trying to run with Nix will result in the same SSL error).

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
nix run nixpkgs.nix-info -c nix-info -m
warning: unable to download 'https://cache.nixos.org/lkjpbd9k889yqp1zr0i8m05v9mpjgx89.narinfo': SSL peer certificate or SSH remote key was not OK (60);
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70939
