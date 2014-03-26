From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] icedtea7, icedtea7_web: New packages
Date: Wed, 26 Mar 2014 20:04:15 +0000
Message-ID: <2018.c38732517@nixpkgs.nixlore.dev>
In-Reply-To: <2018@nixpkgs.nixlore.dev>
References: <2018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2018#issuecomment-38732517
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added icedtea7_web package, which provides an implementation of the Java Web plugin and the Java Web Start technologies.

I have tested them both and they seem to work fine, but it required a small workaround in the way IcedTea was packaged (see commit be8667627a060f9e4ee76751f9a703bcde2b3ebe ).

Specifically, I have tested the Java Web plugin by overriding pkgs.jrePlugin to be pkgs.icedtea7_web, which now works fine in both Firefox and Chromium. Java Web Start also appears to be working fine now.

Using the same reasoning as for IcedTea, it would be great if in the future we switch to using IcedTea-Web as the default JRE plugin for browsers.
