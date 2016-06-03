From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 0.4 -> 1.16.1
Date: Fri, 03 Jun 2016 09:22:57 +0000
Message-ID: <15947.c223532214@nixpkgs.nixlore.dev>
In-Reply-To: <15947@nixpkgs.nixlore.dev>
References: <15947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15947#issuecomment-223532214
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- No need to add unzip as a dependency and explicitly call it in unpackPhase.
  The [default unpackPhase](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L542) will try to figure out the archive type and should do everything automagically for you if you set the `src` attribute of the derivation. (either move it down into `mkDerivation {` or use `inherit src` inside `mkDerivation`)
- I think the assertion for system can be replaced with `meta.platforms = [ "i686-linux" "x86_64-linux" ]`
