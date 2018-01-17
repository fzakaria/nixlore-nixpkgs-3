From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [WIP] anbox: init at 2018-01-06
Date: Wed, 17 Jan 2018 18:26:59 +0000
Message-ID: <33970.c358397231@nixpkgs.nixlore.dev>
In-Reply-To: <33970@nixpkgs.nixlore.dev>
References: <33970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33970#issuecomment-358397231
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's awesome! Thanks for the link.
I neglected to mention that this does build and run, I just need to see how pkg-provided kernel modules are usually done, and it looks like you guys already got it working –  I should be able to cherry pick the NixOS module commits for that! Looks like you guys finished the udev rules, etc. Also looks like you were able to figure out gmock which is nice; I just disabled testing to get it to build.

I like how the linked commits include process-cpp and friends in the anbox cfg for simplicity. Main issue I had to hunt down was newer boost versions (>=1.60) causing issues due to the use of deprecated functions – Anbox only used deprecated functions in one location (might submit upstream pr) but process-cpp and libproperties haven't been updated I suppose due to Ubuntu using an older boost dist-wide...

Also had no idea about fetchbzr

Would eventually like to test this on ARM on my rpi2/nitrogen6x as that's my use case.
