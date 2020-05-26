From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: 3.5 -> 3.8.9.3
Date: Tue, 26 May 2020 14:29:27 +0000
Message-ID: <88889.c634061164@nixpkgs.nixlore.dev>
In-Reply-To: <88889@nixpkgs.nixlore.dev>
References: <88889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88889#issuecomment-634061164
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off, i do not own a calibration device. Since i was asked, i am doing a review as far as i can. 
I checked it out with `nixpkgs-review pr --eval local 88889`, and started it in the resulting shell with `displaycal`.

Result of nixpkgs-review
1 package built:
displaycal

Application started without significant errors, at least did not stop execution.
`ImportError: No module named faulthandler`, probably when handling this warning:
`Warning: org.freedesktop.DBus.Error.ServiceUnknown: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ColorManager was not provided by any .service files: org.freedesktop.ColorManager` which does not surprise since i am running on sway and do not have the x11 `colord` service running.

Next were some warnings about missing app icons (the one, that represent the displaycal application), but i couldn't care less about these.

I clicked around (as far as it goes without calibration device) and so far everything works.

Good job, thanks @paperdigits
