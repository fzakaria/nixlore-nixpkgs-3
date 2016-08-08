From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput.accelProfile: improve docs & new default
Date: Mon, 08 Aug 2016 12:52:57 +0000
Message-ID: <17592.c238226182@nixpkgs.nixlore.dev>
In-Reply-To: <17592@nixpkgs.nixlore.dev>
References: <17592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17592#issuecomment-238226182
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May I suggest to change the option to a types.nullOr with an optionalString (just like cfg.accelSpeed for example)? Let the driver handle the default case, and the fallback to the second case. Use the option only to override the driver's decision

Sounds good. I’d keep the enum and the descriptions of `flat` and `adaptive` and additionally link to the API for the relevant function. That way the UX is good an people can discover if there is additional profiles that need to be patched in.
