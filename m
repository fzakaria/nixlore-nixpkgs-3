From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: enable kernel crypto api support again
Date: Sat, 08 Jun 2019 09:10:02 +0000
Message-ID: <62838.c500109113@nixpkgs.nixlore.dev>
In-Reply-To: <62838@nixpkgs.nixlore.dev>
References: <62838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62838#issuecomment-500109113
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out again. Unfortunately they probably just take too long for ofborg. Ran both tests locally though.

I'd like to wait for @cript0nauta to maybe test this on his machine.

There are more `algif` modules and I wasn't sure which ones are needed. I deduced `algif_skcipher` was needed by looking at which modules were loaded after some `cryptsetup` operations were executed. I just noticed that `cryptsetup` also supports AEAD modes with LUKS2 but they are experimental. For this to work the `algif_aead` module is required. Not sure if we want to include it now or later when it is marked as stable.

For completeness, there are two more `algif` modules that are not needed according to cryptsetup's source code:
  * `algif_hash`
  * `algif_rng`
