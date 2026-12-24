From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdigidoc: 4.9.1 -> 4.11.2
Date: Thu, 24 Dec 2026 11:00:47 +0000
Message-ID: <606852.c8030604491@nixpkgs.nixlore.dev>
In-Reply-To: <606852@nixpkgs.nixlore.dev>
References: <606852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606852#issuecomment-8030604491
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unfortunately still fails with openssl verification errors during the signing process. For example, when using the ID Card:

> ASiC_E.cpp:255 Failed to sign container.
Connect.cpp:156 Failed to create ssl connection with host: 'eid-dd.ria.ee:443'
SSL routines:0 error:0A000086:SSL routines::certificate verify failed

I'm not quite sure what's up there. Archlinux AUR seems to package a custom git commit past the 4.11.2 tag, and a custom libdigidoc commit as well. The [AUR history](https://aur.archlinux.org/cgit/aur.git/log/PKGBUILD?h=qdigidoc4) also mentions openssl4 is being used, while we're still using openssl3 (with `openssl_4_0` already EOL and qdigicoc not building with `openssl_4_1`):

```
/build/source/client/libcdoc/cdoc/Certificate.cpp: In member function 'std::string libcdoc::Certificate::getName(int) const':
/build/source/client/libcdoc/cdoc/Certificate.cpp:38:44: error: invalid conversion from 'const X509_NAME*' {aka 'const X509_name_st*'} to 'X509_NAME*' {aka 'X509_name_st*'} [-fpermissive]
   38 |     X509_NAME *name = X509_get_subject_name(cert.get());
      |                       ~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~
      |                                            |
      |                                            const X509_NAME* {aka const X509_name_st*}
/build/source/client/libcdoc/cdoc/Certificate.cpp:44:45: error: invalid conversion from 'const X509_NAME_ENTRY*' {aka 'const X509_name_entry_st*'} to 'X509_NAME_ENTRY*' {aka 'X509_name_entry_st*'} [-fpermissive]
   44 |     X509_NAME_ENTRY *e = X509_NAME_get_entry(name, pos);
      |                          ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~
      |                                             |
      |                                             const X509_NAME_ENTRY* {aka const X509_name_entry_st*}
make[2]: *** [client/libcdoc/cdoc/CMakeFiles/cdoc.dir/build.make:205: client/libcdoc/cdoc/CMakeFiles/cdoc.dir/Certificate.cpp.o] Error 1
```

@metsma, @00kv can you clarify which openssl version this should build with, and why arch uses a custom git commit?
