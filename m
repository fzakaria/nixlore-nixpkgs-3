From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-table-with-plugins: init at 1.9.11
Date: Thu, 14 Apr 2016 23:16:41 +0000
Message-ID: <14672.c210199978@nixpkgs.nixlore.dev>
In-Reply-To: <14672@nixpkgs.nixlore.dev>
References: <14672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14672#issuecomment-210199978
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laMudri Please correct me if I am wrong, but the [ibus wrapper](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/inputmethods/ibus/wrapper.nix) already merges `ibus` and engines `share` folders, so the `ibus-table-with-plugins-` wrapper look redundant.

I think this should be enough:

```
i18n.inputMethod = {
  enabled = "ibus";
  ibus.engines = with pkgs.ibus-engines; [ table-others ];
};
```
