From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.fetchhg uses global /etc/mercurial/hgrc
Date: Thu, 16 Mar 2017 16:00:39 +0000
Message-ID: <23128.c287104484@nixpkgs.nixlore.dev>
In-Reply-To: <23128@nixpkgs.nixlore.dev>
References: <23128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23128#issuecomment-287104484
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just to let you know:  I tried this out on current NixOS unstable ("17.09pre102667.2839b10").  When I tried to evaluate
```
{ nixpkgs ? import <nixpkgs> {} }:
with nixpkgs;
stdenv.mkDerivation {
  name = "letsbreak";
  src = fetchhg {
    url = "http://www.mercurial-scm.org/repo/hg";
    rev = "fb1b5cd17664";
  };
  buildPhase = ":";
  installPhase = "touch $out";
}
```
with sandboxing on, i got the same error message as you, which was ``abort: error: Name or service not known``.
When I tried to evaluate
```
{ nixpkgs ? import <nixpkgs> {} }:
with nixpkgs;
stdenv.mkDerivation {
  name = "letsbreak";
  src = fetchhg {
    url = "http://www.mercurial-scm.org/repo/hg";
    rev = "fb1b5cd17664";
    sha256 = "0m8rh409xxmkbzcbzi5p3v1542bjp840jq2p6v97fclr3f1bisgd";
  };
  buildPhase = ":";
  installPhase = "touch $out";
}
```
with sandboxing on (note the additional sha256) it worked fine, even with "astastasdf" in my ``/etc/mercurial/hgrc``.
