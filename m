From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: albert is not working: no result for queries
Date: Sat, 11 Mar 2017 13:35:53 +0000
Message-ID: <23710.c285867098@nixpkgs.nixlore.dev>
In-Reply-To: <23710@nixpkgs.nixlore.dev>
References: <23710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23710#issuecomment-285867098
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be better to modify albert source code to add the plugins directory (in the store location for albert) to the list of directories used to search plugins.

With the following snippet of code added to `default.nix`, albert works, without the need to use the `-p` command line option.

``` nix
  postPatch = ''
    sed -i "/QStringList dirs = {/a    \"$out/lib\"," \
      src/lib/albert/src/pluginsystem/extensionmanager.cpp
  '';
```
