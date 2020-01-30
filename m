From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Thu, 30 Jan 2020 17:30:46 +0000
Message-ID: <78880.c580366012@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-580366012
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is actually building with speechd support when using GTK:

https://salsa.debian.org/mozilla-team/firefox/blob/43662dc37d3a4ee1d372ff6fd3edd6123da0b668/toolkit/moz.configure#L771-784

We might need to use hardcode the path to speechd library:

https://salsa.debian.org/mozilla-team/firefox/blob/43662dc37d3a4ee1d372ff6fd3edd6123da0b668/dom/media/webspeech/synth/speechd/SpeechDispatcherService.cpp#L321
