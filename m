From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: do jumbo builds
Date: Fri, 27 Jul 2018 11:18:40 +0000
Message-ID: <43658.c408389781@nixpkgs.nixlore.dev>
In-Reply-To: <43658@nixpkgs.nixlore.dev>
References: <43658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43658#issuecomment-408389781
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the start it brings down number of targets from 30k to 20k. Around 16k it moves really slow because it starts building core browser parts in several huge jumbo pieces.

After all, it finished within an hour or so, but with an error:
```
[20063/20063] LINK ./chrome
FAILED: chrome
python "../../build/toolchain/gcc_link_wrapper.py" --output="./chrome" -- g++ -pie -Wl,--version-script=../../build/linux/chrome.map -Wl,--fatal-warnings -fPIC -Wl,-z,noexecstack -Wl,-z,now -Wl,-z,relro -Wl,-z,defs -Wl,--as-needed -fuse-ld=gold -B/nix/store/frqm8gncayv83s3hrv7hpldp865gbspc-gcc-wrapper-7.3.0/bin -m64 -Wl,-O2 -Wl,--gc-sections -nodefaultlibs -Wl,-rpath-link=. -Wl,--disable-new-dtags -Wl,--export-dynamic -L/nix/store/lgl3w7k7rm2qi99r94aarcgippppwsc5-glib-2.56.0/lib -L/nix/store/rb6pjl41sfrvmc1xv2920f1fiiyjnpn8-nspr-4.19/lib -L/nix/store/1qvvy6jiypcl3k17cca98pm9h0vzzdy9-nss-3.38/lib64 -L/nix/store/7i5vzsl3smhc2cm4liv7h60j9cljbg68-dbus-1.12.8-lib/lib -L/nix/store/zn2wkqw41wfhzc1ic9acxna1wsm1qnai-libpng-apng-1.6.34/lib -L/nix/store/1zmgrk3n6k8g6dc9m0igd9w11c49x0qx-zlib-1.2.11/lib -L/nix/store/hppcvqph8s7iwxi3ic42fhddlh3jc6iy-libpulseaudio-11.1/lib -L/nix/store/kplm8akg9zqlp8c6s5p39286pnyyrf5v-libopus-1.2.1/lib -L/nix/store/fyzial432pxv898ra2i943qdh9dswj25-cairo-1.15.12/lib -L/nix/store/iib8rczppxxkq9pqvwi20hq1vm270h2l-pango-1.42.1/lib -L/nix/store/g6ajksi37j2fi71irw0d7lyikfa42mg5-fribidi-1.0.4/lib -L/nix/store/435xiwbkjva9jbvc4n5i3c0rkmca3kfr-atk-2.28.1/lib -L/nix/store/0hkf91b5bdgbf3rv954k20pmhix74jc2-at-spi2-atk-2.26.2/lib -L/nix/store/gii255q9k5nxkszp0rz3cy3ndrn1y9lb-flac-1.3.2/lib -L/nix/store/v7q76c3cccxqqhwhl0930gldn47pav2i-gdk-pixbuf-2.36.12/lib -L/nix/store/lbphi7iab5yqzk50p1dilcb89n913vjd-gtk+3-3.22.30/lib -L/nix/store/ijkl2zjm1igk199mjcimyfsan0j890wk-libxslt-1.1.32/lib -L/nix/store/566sfdyw4npfchy3raj5i4ipl59h36rb-libxml2-2.9.8/lib -o "./chrome" -Wl,--start-group @"./chrome.rsp"  -Wl,--end-group   -lc -lgcc_s -lm -lrt -ldl -lpthread -lX11 -lX11-xcb -lxcb -lXcomposite -lXcursor -lXdamage -lXext -lXfixes -lXi -lXrender
-lXtst -lgmodule-2.0 -lgobject-2.0 -lgthread-2.0 -lglib-2.0 -lsmime3 -lnss3 -lnssutil3 -lplds4 -lplc4 -lnspr4 -lcups -lz -lcrypt -lexpat -ldbus-1 -latomic -lXss -lpng16 -lwebp -lwebpdemux -lwebpmux -lXrandr -lresolv -lsnappy -lpci -lasound -lpulse -lopus -lpangocairo-1.0 -lpango-1.0 -lfribidi -lcairo -latk-1.0 -latk-bridge-2.0 -lminizip -lFLAC -lgtk-3 -lgdk-3 -lcairo-gobject -lgdk_pixbuf-2.0 -lgio-2.0 -lxslt -lxml2
obj/components/language/content/browser/language_code_locator/language_code_locator.o:language_code_locator.cc:function language::LanguageCodeLocator::GetLanguageCode(double, double) const: error: undefined reference to 'base::BasicStringPiece<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >::BasicStringPiece(char const*)'
obj/components/language/content/browser/language_code_locator/language_code_locator.o:language_code_locator.cc:function language::LanguageCodeLocator::GetLanguageCode(double, double) const: error: undefined reference to 'base::BasicStringPiece<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > >::BasicStringPiece(char const*)'
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.
```
I cherry-picked this PR on top of https://github.com/NixOS/nixpkgs/pull/44132, it seems jumbo build doesn't always work. I'll recheck that PR separately, but I'm sure it used to work.
