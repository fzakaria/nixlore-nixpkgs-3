From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switching to 18.09 from 18.03 fails due to libpulseaudio-vanilla: value is a boolean while a set was expected
Date: Sun, 07 Oct 2018 13:26:14 +0000
Message-ID: <48001.c427653459@nixpkgs.nixlore.dev>
In-Reply-To: <48001@nixpkgs.nixlore.dev>
References: <48001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48001#issuecomment-427653459
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to fix it by myself, the problem is in the following config:

<pre>
{ config, pkgs, ... }:
let
  unstable = import <nixos-unstable> {config = config.nixpkgs.config;};
in {
...
nixpkgs.config = {
  allowUnfree = true;
  firefox.drmSupport = true;
  packageOverrides = pkgs: {
   tor-browser-bundle-bin = pkgs.tor-browser-bundle-bin.override { pulseaudioSupport = true; };
  pulseaudio = true;
 };
};
</pre>

Commenting out this part, which I put in there to enable pulseaudio support for the tor browser, fixed it:
<pre>
  packageOverrides = pkgs: {
   tor-browser-bundle-bin = pkgs.tor-browser-bundle-bin.override { pulseaudioSupport = true; };
  pulseaudio = true;
};
</pre>
