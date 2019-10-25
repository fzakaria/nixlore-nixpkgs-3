From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] mariadb-connector-c: reduce closure size
Date: Fri, 25 Oct 2019 07:36:46 +0000
Message-ID: <71860.c546240125@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860#issuecomment-546240125
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this update error:
```
building '/nix/store/x6brfn2qj50svxmjnn8x9ynp54z107mn-lua5.2-luadbi-mysql-0.7.2-1.drv'...
building '/nix/store/pc5a6ygripsrgz6c3cm3ykhyzji7p00f-perl5.30.0-DBD-mysql-4.050.drv'...
unpacking sources
unpacking source archive /nix/store/yfyjaacv1q6cdvf48i9p16phb0asqkiq-DBD-mysql-4.050.tar.gz
source root is DBD-mysql-4.050
setting SOURCE_DATE_EPOCH to timestamp 1547024428 of file DBD-mysql-4.050/META.json
patching sources
configuring
unpacking sources
unpacking source archive /nix/store/73x4fh5lalcxksi767sa58npdsq9bycw-luadbi-mysql-0.7.2-1.src.rock
patching ./lib/DBD/mysql.pm...
patching ./t/56connattr.t...
Done. You may now enter directory
luadbi-mysql-0.7.2-1/luadbi
and type 'luarocks make' to build.
source root is ./luadbi-mysql-0.7.2-1/luadbi
setting SOURCE_DATE_EPOCH to timestamp 1555110721 of file ./luadbi-mysql-0.7.2-1/luadbi/vc++/luadbi.sln
patching sources
configuring
building
patching script interpreter paths in .
installing
Error: Could not find header file for MYSQL
  No file mysql.h in /nix/store/iagmkzffrbp5cadzrmj5gmb5wx7rmx9v-mariadb-connector-c-3.1.2/include/mysql
You may have to install MYSQL in your system and/or pass MYSQL_DIR or MYSQL_INCDIR to the luarocks command.
Example: luarocks install luadbi-mysql MYSQL_DIR=/usr/local
builder for '/nix/store/x6brfn2qj50svxmjnn8x9ynp54z107mn-lua5.2-luadbi-mysql-0.7.2-1.drv' failed with exit code 1
```
