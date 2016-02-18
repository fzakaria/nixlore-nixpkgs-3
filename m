From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Thu, 18 Feb 2016 23:57:40 +0000
Message-ID: <11254.c185985111@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-185985111
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like using `mkRenamedOptionModule` with different types was not a good idea.
I updated the PR to remove the following:

```
(mkRenamedOptionModule [ "programs" "ibus" "enable" ]  [ "i18n" "inputMethod" "enabled" ])
```

An example configuration for using ibus would be:

```
  i18n.inputMethod = {
    enabled = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ hangul mozc anthy ];
  };
```
