From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Mon, 16 Oct 2017 11:49:08 +0000
Message-ID: <30434.c336863213@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-336863213
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to build this:
```
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "foo";
  buildCommand = ''
    cp /tmp/test-file $out
  '';
}
```
with `touch /tmp/test-file; nix-build foo.nix`. It should fail if sandboxing is enabled.
