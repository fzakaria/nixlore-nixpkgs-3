From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark doesn't run from nix-shell
Date: Thu, 21 Sep 2017 12:36:28 +0000
Message-ID: <29638.c331143368@nixpkgs.nixlore.dev>
In-Reply-To: <29638@nixpkgs.nixlore.dev>
References: <29638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29638#issuecomment-331143368
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean running the binary from the build tree without make install
Yes. I just run buildPhase then i run the "build/run/wireshark" binary.

I haven't developed in a long time for wireshark but it suddenly came back to me that you have to do
`WIRESHARK_RUN_FROM_BUILD_DIRECTORY=1 ./wireshark`
(see https://www.wireshark.org/docs/wsdg_html_chunked/ChSrcRunFirstTime.html)

It's a bit unpractical and not completely foolproof as it doesn't find other libraries too but it doesn't stop the main binary from running. 
```
/home/teto/wireshark/build/run/extcap/androiddump: error while loading shared libraries: libwiretap.so.0: cannot open shared object file: No such file or directory
/home/teto/wireshark/build/run/extcap/udpdump: error while loading shared libraries: libwsutil.so.0: cannot open shared object file: No such file or directory
/home/teto/wireshark/build/run/extcap/sshdump: error while loading shared libraries: libwsutil.so.0: cannot open shared object file: No such file or directory
/home/teto/wireshark/build/run/extcap/ciscodump: error while loading shared libraries: libwsutil.so.0: cannot open shared object file: No such file or directory
/home/teto/wireshark/build/run/extcap/randpktdump: error while loading shared libraries: libwiretap.so.0: cannot open shared object file: No such file or directory
```
Problem solved. My bad.
