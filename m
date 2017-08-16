From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.mpd: allow configuring playlist directory
Date: Wed, 16 Aug 2017 14:17:23 +0000
Message-ID: <28252.c322785872@nixpkgs.nixlore.dev>
In-Reply-To: <28252@nixpkgs.nixlore.dev>
References: <28252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28252#issuecomment-322785872
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or you could do what @fpletz suggests and use quoting to make the default text literally render as `${dataDir}/playlist` &c. The important thing is to avoid the manual becomig dependent on the user's configuration.

Doing
```nix
let
  dataDirDefault = "/var/lib/mpd";
in ...
```
and using `dataDirDefault` when constructing the `default` values removes the need for `defaultText` (it's kind of a kludge so should probably be used as little as possible).
