From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl/fetchzip fails based on file extension?
Date: Wed, 24 Apr 2019 14:48:24 +0000
Message-ID: <60157.c486274172@nixpkgs.nixlore.dev>
In-Reply-To: <60157@nixpkgs.nixlore.dev>
References: <60157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60157#issuecomment-486274172
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively the culprit is https://github.com/NixOS/nixpkgs/blob/ad4f7dd90e098f344114bc8f54ab5025233f1ffe/pkgs/build-support/fetchzip/default.nix#L30

I thought passing `curlOpts` to `fetchzip`, which passes it through to `fetchurl` - might work but the `-o` option is already taken when `downloadToTemp` ( https://github.com/NixOS/nixpkgs/blob/ad4f7dd90e098f344114bc8f54ab5025233f1ffe/pkgs/build-support/fetchzip/default.nix#L22 ) is `true`.
