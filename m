From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: 6.1.2 -> 6.2.0
Date: Thu, 23 Apr 2020 18:25:49 +0000
Message-ID: <84771.c618571170@nixpkgs.nixlore.dev>
In-Reply-To: <84771@nixpkgs.nixlore.dev>
References: <84771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84771#issuecomment-618571170
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kodi fail to build:
```
/build/source/xbmc/cores/VideoPlayer/DVDCodecs/Video/AddonVideoCodec.cpp:238:187:   required from here
/nix/store/d9vvjandibgxpjswpl487ja6gqcqjfw9-fmt-6.2.0-dev/include/fmt/format.h:2717:53: error: 'class fmt::v6::basic_printf_context<std::back_insert_iterator<fmt::v6::internal::buffer<char> >, char>' has no member named 'error_handler'
 2717 |                                                 ctx.error_handler());
      |                                                 ~~~~^~~~~~~~~~~~~
/nix/store/d9vvjandibgxpjswpl487ja6gqcqjfw9-fmt-6.2.0-dev/include/fmt/format.h:2720:65: error: cannot convert 'fmt::v6::basic_string_view<char>' to 'int'
 2720 |     value = internal::get_dynamic_spec<Handler>(ctx.arg(ref.val.name),
      |                                                         ~~~~~~~~^~~~
      |                                                                 |
      |                                                                 fmt::v6::basic_string_view<char>
In file included from /build/source/xbmc/utils/StringUtils.h:32,
                 from /build/source/xbmc/utils/Digest.h:18,
                 from /build/source/xbmc/addons/Repository.h:16,
                 from /build/source/xbmc/addons/AddonManager.h:13,
                 from /build/source/xbmc/addons/binary-addons/BinaryAddonManager.h:11,
                 from /build/source/xbmc/addons/binary-addons/AddonDll.h:11,
                 from /build/source/xbmc/addons/binary-addons/AddonInstanceHandler.h:11,
                 from /build/source/xbmc/cores/VideoPlayer/DVDCodecs/Video/AddonVideoCodec.h:13,
                 from /build/source/xbmc/cores/VideoPlayer/DVDCodecs/Video/AddonVideoCodec.cpp:9:
/nix/store/d9vvjandibgxpjswpl487ja6gqcqjfw9-fmt-6.2.0-dev/include/fmt/printf.h:363:22: note:   initializing argument 1 of 'fmt::v6::basic_printf_context<OutputIt, Char>::format_arg fmt::v6::basic_printf_context<OutputIt, Char>::arg(int) const [with OutputIt = std::back_insert_iterator<fmt::v6::internal::buffer<char> >; Char = char; fmt::v6::basic_printf_context<OutputIt, Char>::format_arg = fmt::v6::basic_format_arg<fmt::v6::basic_printf_context<std::back_insert_iterator<fmt::v6::internal::buffer<char> >, char> >]'
  363 |   format_arg arg(int id) const { return args_.get(id); }
      |                  ~~~~^~
In file included from /build/source/xbmc/utils/StringUtils.h:29,
                 from /build/source/xbmc/utils/Digest.h:18,
                 from /build/source/xbmc/addons/Repository.h:16,
                 from /build/source/xbmc/addons/AddonManager.h:13,
                 from /build/source/xbmc/addons/binary-addons/BinaryAddonManager.h:11,
                 from /build/source/xbmc/addons/binary-addons/AddonDll.h:11,
                 from /build/source/xbmc/addons/binary-addons/AddonInstanceHandler.h:11,
                 from /build/source/xbmc/cores/VideoPlayer/DVDCodecs/Video/AddonVideoCodec.h:13,
                 from /build/source/xbmc/cores/VideoPlayer/DVDCodecs/Video/AddonVideoCodec.cpp:9:
/nix/store/d9vvjandibgxpjswpl487ja6gqcqjfw9-fmt-6.2.0-dev/include/fmt/format.h:2721:53: error: 'class fmt::v6::basic_printf_context<std::back_insert_iterator<fmt::v6::internal::buffer<char> >, char>' has no member named 'error_handler'
 2721 |                                                 ctx.error_handler());
      |                                                 ~~~~^~~~~~~~~~~~~
make[2]: *** [build/cores/VideoPlayer/codecs/video/CMakeFiles/dvdvideocodecs.dir/build.make:80: build/cores/VideoPlayer/codecs/video/CMakeFiles/dvdvideocodecs.dir/AddonVideoCodec.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:9541: build/cores/VideoPlayer/codecs/video/CMakeFiles/dvdvideocodecs.dir/all] Error 2

```
