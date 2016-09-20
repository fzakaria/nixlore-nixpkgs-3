From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libiconv-osx is borken on macOS 10.12 Sierra
Date: Tue, 20 Sep 2016 09:18:44 +0000
Message-ID: <18461.c248248592@nixpkgs.nixlore.dev>
In-Reply-To: <18461@nixpkgs.nixlore.dev>
References: <18461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18461#issuecomment-248248592
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I don't think the `libiconv` issue is completely fixed in `staging`. I'm running into these `ghc` bootstrapping failures: 

http://hydra.nixos.org/build/40406993

except on macOS 10.12, rather than whatever hydra is running.

Here's a question: as far as I understand it, Darwin `stdenv` goes out of its way to use Apple's `libiconv` source, but someow Nix ends up with a different list of global symbols in its `libiconv` than Apple's provided `libiconv`. Why is that?

```
 nm -gU /usr/lib/libiconv.2.dylib 
00000000000f2d80 S ___iconv_2VersionNumber
00000000000f2d50 S ___iconv_2VersionString
00000000000f4750 D __libiconv_version
0000000000001c80 T _aliases2_lookup
0000000000001ae5 T _aliases_lookup
0000000000003174 T _iconv
00000000000034b7 T _iconv_canonicalize
0000000000003196 T _iconv_close
0000000000001cdd T _iconv_open
00000000000031a3 T _iconvctl
00000000000032ac T _iconvlist
0000000000015f0d T _libiconv_relocate
0000000000015e54 T _libiconv_set_relocation_prefix
0000000000015ab3 T _locale_charset
000000000000153e T _utf8_decodestr
00000000000011f8 T _utf8_encodestr
00000000000f4730 D _utf_extrabytes

 nm -gU /nix/store/5h0xi7cz5yrf9904jfv1ss54c1gsyzcg-libiconv-osx-10.11.6/lib/libiconv.2.dylib 
00000000000e3220 D __libiconv_version
0000000000002800 T _iconv
0000000000002b40 T _iconv_canonicalize
0000000000002830 T _iconv_close
0000000000001320 T _iconv_open
0000000000002840 T _iconvctl
0000000000002950 T _iconvlist
0000000000014690 T _libiconv_set_relocation_prefix
```

The Apple-provided `libiconv` shown above is from my 10.12 system and I understand the 10.12 `libiconv` source isn't available yet, but the same symbol names are exported from the Apple-provided `libiconv` on 10.11.6, so nothing has changed in this regard.
