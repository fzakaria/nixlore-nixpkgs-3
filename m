From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] openssl 1.0.2p & 1.1.0i
Date: Thu, 16 Aug 2018 13:42:30 +0000
Message-ID: <45082.c413549813@nixpkgs.nixlore.dev>
In-Reply-To: <45082@nixpkgs.nixlore.dev>
References: <45082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413549813
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say even thought it is crashing within openssl its Tor's fault since it is documented...

from the changelog:
```
+  *) Make EVP_PKEY_asn1_new() a bit stricter about its input.  A NULL pem_str
+     parameter is no longer accepted, as it leads to a corrupt table.  NULL
+     pem_str is reserved for alias entries only.
+     [Richard Levitte]
```
the backtrace of the test:
```
0x00007ffff70b35f5 in EVP_PKEY_asn1_set_public () from /nix/store/wqn1vcbm0za87cgxdy86p1ar1risgypr-openssl-1.0.2p/lib/libcrypto.so.1.0.0
(gdb) bt
#0  0x00007ffff70b35f5 in EVP_PKEY_asn1_set_public () from /nix/store/wqn1vcbm0za87cgxdy86p1ar1risgypr-openssl-1.0.2p/lib/libcrypto.so.1.0.0
#1  0x0000555555806ff0 in test_tortls_cert_matches_key (ignored=<optimized out>) at src/test/test_tortls.c:583
```
and the actual test code:
```C
  static void
  test_tortls_cert_matches_key(void *ignored)
  {
    (void)ignored;
    int res;
    tor_tls_t *tls;
    tor_x509_cert_t *cert;
    X509 *one = NULL, *two = NULL;
    EVP_PKEY_ASN1_METHOD *meth = EVP_PKEY_asn1_new(999, 0, NULL, NULL);
    EVP_PKEY_asn1_set_public(meth, NULL, NULL, fixed_pub_cmp, NULL, NULL, NULL);

```
If you (or anyone) doesn't beat me to it I'll try to look into this this evening or tomorrow.
