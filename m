From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boost 1.70 cmake config broken
Date: Thu, 20 Jun 2019 14:05:48 +0000
Message-ID: <63104.c504039223@nixpkgs.nixlore.dev>
In-Reply-To: <63104@nixpkgs.nixlore.dev>
References: <63104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63104#issuecomment-504039223
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it makes perfect sense to leave cmake files in the dev output.

One workaround that doesn't require any understanding of how boost builds itself is to just patch this with brute force. Something like:
```
postInstall = stdenv.lib.optionalString (lib.versionAtLeast "1.70" version) ''
  for file in "$dev/lib/cmake/"*/*.cmake; do
    substituteInPlace $file \
      --replace 'get_filename_component(_BOOST_CMAKEDIR " "get_filename_component(_BOOST_CMAKEDIR "'$dev/lib/cmake/'" ABSOLUTE)' \
      --replace 'get_filename_component(_BOOST_INCLUDEDIR " "get_filename_component(_BOOST_INCLUDEDIR "'$dev/include/'" ABSOLUTE)' \
      --replace 'get_filename_component(_BOOST_LIBDIR " "get_filename_component(_BOOST_LIBDIR "'$out/lib/'" ABSOLUTE)'
  done
'';
```
This is just a sketch of a possible workaround, I didn't test it in any way.
