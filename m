From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Tue, 31 Jul 2018 21:32:16 +0000
Message-ID: <44183.c409374867@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-409374867
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be two different problems on 4.14.56 (14.55 is the last working one, although I'm not sure the kernel bump is responsible for it) and on 4.17*. In the case of 14.56 I get a single character of _ on the screen in the left upper corner and that's all, only way to exit is REISUB, while on 4.17.* I get no display at all.

Appending nomodeset to kernel params, I get blinking terminal in the former case, while normally working one with the latter, not sure why the blinking, but it doesn't even read keystrokes, only between two blinks, so it was frustrating to write in my password. 

As for the 17.* error, I think it is actually caused by the kernel, because I just installed gentoo and with this version it resulted in the same error, no display at all, though I could still login and reboot from terminal; I didn't try 4.14.56 yet on gentoo. 

I tried to locate the 4.14.* bug, not much progress but here it is: 6c44deb181a816c2bcf287eada3155a6840f16b3 works and 69affb8d263c186665300824175610733a374330 is not.
