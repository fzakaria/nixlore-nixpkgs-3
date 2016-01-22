From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types: added someOf
Date: Fri, 22 Jan 2016 09:23:22 +0000
Message-ID: <12534.c173858857@nixpkgs.nixlore.dev>
In-Reply-To: <12534@nixpkgs.nixlore.dev>
References: <12534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12534#issuecomment-173858857
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned at the mailinglist, checking for something like meta.isFcitxPlugin is probably a better way to go (and also allows to easily add plugins without the need to update the option type), but if you really want to match on derivation names, it's probably better to do something like `any (flip hasPrefix x.name) [ "mozc-" "hangul-" ]` or a more complicated way (like splitting of the version off the derivation name).
