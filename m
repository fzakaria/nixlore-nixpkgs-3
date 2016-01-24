From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document policy on `config` options
Date: Sun, 24 Jan 2016 18:21:00 +0000
Message-ID: <12596.c174326841@nixpkgs.nixlore.dev>
In-Reply-To: <12596@nixpkgs.nixlore.dev>
References: <12596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12596#issuecomment-174326841
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has never been an explicit consensus reached on the extend to which we want `config` used or not.

My understanding is that `config` should be used for things that cannot easily be done with `override`, i.e. `config.pulseaudio` is probably fine because that setting affects many other packages in ways that would be hard to configure otherwise.

The `mpv` example you cited, however, is a case where use of `config` feels inappropriate because the exact same thing can be accomplished with overrides.
