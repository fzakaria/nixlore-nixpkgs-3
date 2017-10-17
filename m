From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Tue, 17 Oct 2017 15:35:48 +0000
Message-ID: <30434.c337272555@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-337272555
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, can you allow `/bin/sh` in your sandbox? I think that's the problem.

`build-sandbox-paths =  /bin/sh` and also add all libraries that it depends on. You can do it by running:
```
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "foo";
  buildCommand = ''
    /bin/sh -c 'touch $out'
  '';
}
```
and fixing your `/bin/sh` until it works.
