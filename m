From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrw: 2017-09-17 -> 2019-10-26
Date: Sun, 27 Oct 2019 17:32:55 +0000
Message-ID: <72037.c546716472@nixpkgs.nixlore.dev>
In-Reply-To: <72037@nixpkgs.nixlore.dev>
References: <72037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72037#issuecomment-546716472
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get this building on macos you need to give it the `OpenAL` and `Cocoa` frameworks by adding `++ (stdenv.lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ OpenAL Cocoa ]))` to the `buildInputs`. WFM on macos 10.13.
