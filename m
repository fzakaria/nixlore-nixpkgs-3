From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avr-*: split avr-gcc-libc into separate packages
Date: Tue, 05 Sep 2017 12:04:01 +0000
Message-ID: <29007.c327155272@nixpkgs.nixlore.dev>
In-Reply-To: <29007@nixpkgs.nixlore.dev>
References: <29007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29007#issuecomment-327155272
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binaries work / compile. I am unsure whether the library path needs to be fixed for avr-gcc / avr-libc or not.

avr-gcc needs specific includes for the microcontroller used. If a `atmega644` is used, the libraries reside in `{AVR}/avr/lib/avr5` and for a `atmega8` in `{AVR}/avr/lib/avr4`.
On traditional distributions, all the avr includes / libraries share a common prefix (like /usr/avr/...).
Since the packages are now separate, this means that one needs to supply these paths for the build
process (as laid out in 6a458c169b86725b6d0b21918bee4526a9289c2f).
The question now is whether there is a way to tell avr-gcc/avr-ld: "*Take this path as your relative path and add the correct path for the respective mcu*"
