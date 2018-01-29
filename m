From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zorba glib-2.0 not found
Date: Mon, 29 Jan 2018 02:01:33 +0000
Message-ID: <30683.c361120209@nixpkgs.nixlore.dev>
In-Reply-To: <30683@nixpkgs.nixlore.dev>
References: <30683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30683#issuecomment-361120209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently you have used hash of midnight commander tarball so that is why glib was required.

Something like this should work better:
```nix
with import <nixpkgs> {};
let
  version = "3.0";
in
stdenv.mkDerivation rec {
  name = "zorba-${version}";

  src = fetchurl {
    url = "http://launchpad.net/zorba/trunk/3.0/+download/${name}.tar.gz";
    sha256 = "1zldanlvqbd0p105mpkbwbcmvvknf687qbfw407x88nm3vhkrrwa";
  };

  nativeBuildInputs = [ cmake ninja flex bison ];
  buildInputs = [ libxml2 libuuid xercesc icu curl libxslt ];

  meta = with stdenv.lib; {
    description = "NoSQL(XQuery/JSONiq) Query Processor written in C++.";
    homepage = http://www.zorba.io/;
    license = licenses.apache;
    platforms = platforms.unix;
    maintainers = [ maintainers.florian ];
  };
}
```
