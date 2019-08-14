From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QSql drivers missing
Date: Wed, 14 Aug 2019 01:42:08 +0000
Message-ID: <66547.c521070175@nixpkgs.nixlore.dev>
In-Reply-To: <66547@nixpkgs.nixlore.dev>
References: <66547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66547#issuecomment-521070175
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel something (incredibly sloppy) like this seems to work for building:
```
~/nixpkgs> cat test.nix
{
  mysqlSupport ? true,
  oracleSupport ? false,
  odbcSupport ? true,
  postgresqlSupport ? true,
  tdsSupport ? false
}:
let
  pkgs = import <nixpkgs> {};
in
with pkgs;

stdenv.mkDerivation {
  pname = "qt5-sqldrivers";
  version = (import <nixpkgs/pkgs/development/libraries/qt-5/5.12/srcs.nix> { inherit fetchurl; mirror = "https://download.qt.io"; }).qtbase.version;

  src = (import <nixpkgs/pkgs/development/libraries/qt-5/5.12/srcs.nix> { inherit fetchurl; mirror = "https://download.qt.io"; }).qtbase.src;

  sourceRoot = "qtbase-everywhere-src-5.12.0/src/plugins/sqldrivers";

  nativeBuildInputs = [ qt5.qmake ];
  buildInputs =
    lib.optional mysqlSupport mysql.connector-c ++
    lib.optional oracleSupport oracle-instantclient ++
    lib.optional odbcSupport unixODBC ++
    lib.optional postgresqlSupport postgresql ++
    lib.optional tdsSupport freetds
  ;
}
```
