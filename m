From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] gnuradio: 3.7.13.4 -> 3.7.14.0 & more
Date: Tue, 14 Apr 2020 14:31:44 +0000
Message-ID: <84401.c613477914@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401#issuecomment-613477914
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Impressive work! Some questions:

 - Is it feasible to join the common logic from `3.7.nix` and `3.8.nix`?
 - There's now 7 derivations (+plugins attrset) x2 versions:
  - `unwrapped${version}`, `unwrapped${version}-full`, `unwrapped${version}-no-gui`, `gnuradio${version}-no-gui`, `gnuradio${version}`, `gnuradio${version}-with-packages`, `gnuradio${version}-full`. This looks very complex, and I don't quite understand when to use what. Do we really need all of these?
 - I assume some of the different variations exist to get closure sizes down. Is it possible to move this into multiple outputs, like moving python, companion, qtgui, wxgui and utils into separate outputs?
 - IMHO, `gnuradio` should always point to the latest released version - we can add a release note entry and still provide `gnuradio_3_7` as a fallback.
