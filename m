From: "dkellner" <dkellner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: add option to configure S/MIME and GnuPG
Date: Mon, 20 Nov 2017 19:18:04 +0000
Message-ID: <31207.c345799143@nixpkgs.nixlore.dev>
In-Reply-To: <31207@nixpkgs.nixlore.dev>
References: <31207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31207#issuecomment-345799143
X-GitHub-Login: dkellner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm S/MIME works as expected using the new `smimeSupport`. I tested it using:
```
$ nix-build -E 'with import <nixpkgs> { }; callPackage ./mutt-pr-31207.nix { smimeSupport = true; }'
$ result/bin/mutt
```
Furthermore, I dumped the configuration with `mutt -D` and `result/bin/mutt -D` and compared the results:
```diff
128c128
< mailcap_path="~/.mailcap:/nix/store/bvlm8ls85pyvl650i9f3iibgyqggs1ww-mutt-1.9.1/share/mutt/mailcap:/nix/store/bvlm8ls85pyvl650i9f3iibgyqggs1ww-mutt-1.9.1/etc/mailcap:/etc/mailcap:/usr/etc/mailcap:/usr/local/etc/mailcap"
---
> mailcap_path="~/.mailcap:/nix/store/1bvxzdl4s1cr3hhym3hnnp7l8wygkdil-mutt-1.9.1/share/mutt/mailcap:/nix/store/1bvxzdl4s1cr3hhym3hnnp7l8wygkdil-mutt-1.9.1/etc/mailcap:/etc/mailcap:/usr/etc/mailcap:/usr/local/etc/mailcap"
275c275
< smime_decrypt_command=""
---
> smime_decrypt_command="/nix/store/1m0mzcz0aqmlrpjs6606ya2fpsz6f4gs-openssl-1.0.2m-bin/bin/openssl smime -decrypt -passin stdin -inform DER -in %f -inkey %k -recip %c"
278c278
< smime_encrypt_command=""
---
> smime_encrypt_command="/nix/store/1m0mzcz0aqmlrpjs6606ya2fpsz6f4gs-openssl-1.0.2m-bin/bin/openssl smime -encrypt -%a -outform DER -in %f %c"
280,283c280,283
< smime_get_cert_command=""
< smime_get_cert_email_command=""
< smime_get_signer_cert_command=""
< smime_import_cert_command=""
---
> smime_get_cert_command="/nix/store/1m0mzcz0aqmlrpjs6606ya2fpsz6f4gs-openssl-1.0.2m-bin/bin/openssl pkcs7 -print_certs -in %f"
> smime_get_cert_email_command="/nix/store/1m0mzcz0aqmlrpjs6606ya2fpsz6f4gs-openssl-1.0.2m-bin/bin/openssl x509 -in %f -noout -email"
> smime_get_signer_cert_command="/nix/store/1m0mzcz0aqmlrpjs6606ya2fpsz6f4gs-openssl-1.0.2m-bin/bin/openssl smime -verify -in %f -noverify -signer %c -out /dev/null"
> smime_import_cert_command="smime_keys add_cert %f"
286c286
< smime_pk7out_command=""
---
> smime_pk7out_command="/nix/store/1m0mzcz0aqmlrpjs6606ya2fpsz6f4gs-openssl-1.0.2m-bin/bin/openssl smime -verify -in %f -noverify -pk7out"
289c289
< smime_sign_command=""
---
> smime_sign_command="/nix/store/1m0mzcz0aqmlrpjs6606ya2fpsz6f4gs-openssl-1.0.2m-bin/bin/openssl smime -sign -md %d -signer %c -inkey %k -passin stdin -in %f -certfile %i -outform DER"
293,294c293,294
< smime_verify_command=""
< smime_verify_opaque_command=""
---
> smime_verify_command="/nix/store/1m0mzcz0aqmlrpjs6606ya2fpsz6f4gs-openssl-1.0.2m-bin/bin/openssl smime -verify -inform DER -in %s %C -content %f"
> smime_verify_opaque_command="/nix/store/1m0mzcz0aqmlrpjs6606ya2fpsz6f4gs-openssl-1.0.2m-bin/bin/openssl smime -verify -inform DER -in %s %C || /nix/store/1m0mzcz0aqmlrpjs6606ya2fpsz6f4gs-openssl-1.0.2m-bin/bin/openssl smime -verify -inform DER -in %s -nov
```
