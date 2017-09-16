From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor module: add support for transparent proxy and dns
Date: Sat, 16 Sep 2017 15:20:12 +0000
Message-ID: <28939.c329974813@nixpkgs.nixlore.dev>
In-Reply-To: <28939@nixpkgs.nixlore.dev>
References: <28939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28939#issuecomment-329974813
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So i removed `ClientRejectInternalAddresses` and `ClientDNSRejectInternalAddresses` as these are set by default and i added option for `AutomapHostsSuffixes`.

* Please set all new `enable` to `false` by default.
* Also set `automapHostsSuffixes` to `[".onion" ".exit"]` by default (it's
  tor's default).

Some more personal nitpicks:

* My personal OCD requires all options of newly added `mkOption`s to be
  consistently ordered (e.g. `type`, followed `default`, `example`,
  `description`, any consistent order is fine).

* If I were you I would also generalize other places that use isolation
  (both `SOCKSPort`s) with your new `isolationOptions` (just make it
  into a function that takes its `default` as an argument). It can be
  done later, though.
