From: "JamesReynolds" <JamesReynolds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Thu, 21 Nov 2019 10:12:22 +0000
Message-ID: <73810.c557014732@nixpkgs.nixlore.dev>
In-Reply-To: <73810@nixpkgs.nixlore.dev>
References: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810#issuecomment-557014732
X-GitHub-Login: JamesReynolds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this is even stranger... it can't find SSL with everything in the rpath - but can find it when the rpaths are very specific. So this works:

```
$ find ~/.vscode -name System*.so -exec basename {} \; -exec patchelf --print-rpath {} \;
System.Globalization.Native.so
/nix/store/5d57jfb6wk4m5hl7dfv46hc0wlnzkjlq-icu4c-64.2/lib
System.Net.Security.Native.so
/nix/store/2fhgqdw9i45va31ls1fjsdywa0zqgppx-libkrb5-1.17/lib
System.Native.so

System.Net.Http.Native.so
/nix/store/h9vdy2fkz5i82ng5j15bsv0nrxpn9jlf-curl-7.66.0/lib
System.IO.Compression.Native.so
/nix/store/cg9l4lrvfc9azjsdzgfaxkcbfsmyyzmg-zlib-1.2.11/lib
System.Security.Cryptography.Native.OpenSsl.so
/nix/store/z26dmlk813907qs472b1caj7pjdmv9bs-openssl-1.1.1d/lib
```

but this does not:
```
$ find /nix/store/xgbxb46ff4nch7rlsv58ll1f8505jzha-vscode-extension-ms-python-python-2019.10.44104/share/vscode/extensions/ms-python.python/languageServer.0.4.24/ -name System*.so -exec basename {} \; -exec patchelf --print-rpath {} \;
System.Globalization.Native.so
/nix/store/bz63fld1a1hwc1c6cma7zyjbq20fkfln-icu4c-64.2/lib:/nix/store/3imfnws6p22wv5xhxdnr0rwbglackf8c-openssl-1.1.1d-bin/lib
System.Net.Security.Native.so
/nix/store/bz63fld1a1hwc1c6cma7zyjbq20fkfln-icu4c-64.2/lib:/nix/store/3imfnws6p22wv5xhxdnr0rwbglackf8c-openssl-1.1.1d-bin/lib:/nix/store/fvj8qzbcjsr4b2zmnm3v4hsa3hv0z21a-libkrb5-1.17/lib
System.Native.so
/nix/store/bz63fld1a1hwc1c6cma7zyjbq20fkfln-icu4c-64.2/lib:/nix/store/3imfnws6p22wv5xhxdnr0rwbglackf8c-openssl-1.1.1d-bin/lib
System.Net.Http.Native.so
/nix/store/bz63fld1a1hwc1c6cma7zyjbq20fkfln-icu4c-64.2/lib:/nix/store/3imfnws6p22wv5xhxdnr0rwbglackf8c-openssl-1.1.1d-bin/lib:/nix/store/bf8mji0pvnmi2kh1xk87rs7xivn30kq3-curl-7.67.0/lib
System.IO.Compression.Native.so
/nix/store/bz63fld1a1hwc1c6cma7zyjbq20fkfln-icu4c-64.2/lib:/nix/store/3imfnws6p22wv5xhxdnr0rwbglackf8c-openssl-1.1.1d-bin/lib:/nix/store/8wanm00dzn5vlajz1rznbf6dbj8931d6-zlib-1.2.11/lib
System.Security.Cryptography.Native.OpenSsl.so
/nix/store/bz63fld1a1hwc1c6cma7zyjbq20fkfln-icu4c-64.2/lib:/nix/store/3imfnws6p22wv5xhxdnr0rwbglackf8c-openssl-1.1.1d-bin/lib
```

I can do a bit more investigation to see if I can pull a stack trace from vscode running the server - I've got some other bits to do this morning (UK) first though.

*Edit* - It also fails if openssl / icu are flipped around so openssl occurs first.
