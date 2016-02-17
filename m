From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Wed, 17 Feb 2016 00:24:33 +0000
Message-ID: <11254.c184938549@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-184938549
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update: There was a problem with ibus mozc `mozc.xml`, so I updated the `ibus-mozc: 2015-05-02 -> 2.17.2313.102` commit.

@laMudri if it doesn't need to be activated via `i18n.inputMethod.ibus.engines`,  `meta.isIbusEngine` is not needed. The `isIbusEngine` meta is just a way to limit the set of packages that can be used as `i18n.inputMethod.ibus.engines`. (for example `fcitx-table-other` needs `isFcitxEngine`)

I have tested `ibus` with `anthy` but it is good to test it on a different setup to be sure everything works fine.
