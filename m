From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: wrong path fallout from multiple outputs
Date: Thu, 28 Apr 2016 11:22:17 +0000
Message-ID: <15049.c215392998@nixpkgs.nixlore.dev>
In-Reply-To: <15049@nixpkgs.nixlore.dev>
References: <15049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15049#issuecomment-215392998
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think let's do it the way @peterhoeg proposes, but using `getBin` function. The reason is to save the interface -- users now have things like `package = pulseaudioFull` and they would have PulseAudio silently broken because of invalid output selected. `getBin` allows one who truly wants some output to be specified to do so: it has necessary magic so that `package = myPulseaudio.foo` would work as intended.
