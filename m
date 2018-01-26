From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otter-browser: init at 0.9.94
Date: Fri, 26 Jan 2018 19:49:31 +0000
Message-ID: <34275.rc164206558@nixpkgs.nixlore.dev>
In-Reply-To: <34275.rc164011603@nixpkgs.nixlore.dev>
References: <34275@nixpkgs.nixlore.dev> <34275.rc164011603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34275#discussion_r164206558
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/otter/default.nix b/pkgs/applications/networking/browsers/otter/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, qt5, cmake, openssl, gst_all_1, fetchFromGitHub
> +, version ? "0.9.94"
> +, sourceSha ? "19mfm0f6qqkd78aa6q4nq1y9gnlasqiyk68zgqjp1i03g70h08k5"

I'm guessing you mean `overrideAttrs`; the thing with that approach is that it doesn't make overriding it to be a different version as clean, since you don't have the advantage of being able to modify the version inside the recursion which results in a lot more redundancy.

Consider:
```nix
otter-browser.override {
  version = "0.9.93";
  sourceSha = "1qlxpkga7whpkhczzqjs0b0ngih7vzi5q3gqr2nlpi2y2x539d0h";
}
```
vs
```nix
otter-browser.overrideAttrs (o: {
  name = "otter-browser-0.9.93";
  src = fetchFromGitHub {
    owner = "otterbrowser";
    repo = "otter";
    rev = "0.9.93";
    sha256 = "1qlxpkga7whpkhczzqjs0b0ngih7vzi5q3gqr2nlpi2y2x539d0h";
  };
})
```
(only marginally better with a `let` to set the version).

The approach I've taken here allows reusing the existing code.
