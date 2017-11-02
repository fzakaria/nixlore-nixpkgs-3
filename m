From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 5.5.0.1 -> 8.10.76.2
Date: Thu, 02 Nov 2017 18:42:02 +0000
Message-ID: <31129.c341520187@nixpkgs.nixlore.dev>
In-Reply-To: <31129@nixpkgs.nixlore.dev>
References: <31129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31129#issuecomment-341520187
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cruizh Thank you for the feedback, we will improve `CONTRIBUTING`.

`lowPrio` is just a prefix for `callPackage`, you can find examples in `all-packages.nix`. It is needed so that users of skypeforlinux 5 will not upgrade to 8 with a `nix-env -u` (if both derivations have the same `name` — otherwise 8 will not be a candidate for update from 5). I believe it is best not to upgrade to skypeforlinux 8 for the time being.
