From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 17:19:46 +0000
Message-ID: <36881.c372746939@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372746939
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar

> @grahamc Hm, I see your point -- my understanding was only correct given that PulseAudio isn't started by apps when it's not available and this isn't the case as @oxij pointed out so it's a change of behavior.

Well, actually, it's not. On current `master` we link against `libpulseaudio-vanilla` which is `libOnly` version of PulseAudio. That is, our `libpulse` can't start PA daemon unless you have it in PATH already (because it provides no daemon itself), and you're unlikely to have it in PATH unless you enabled the daemon in NixOS.

So, in this regard this PR changes almost nothing. (Sure, somebody could have explicitly put PA daemon into their PATH and started to implicitly to depend on that `libpulse` behavior to start PA daemon, but I think it's only proper to remind them that they are doing it wrong.)
