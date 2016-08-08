From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput.accelProfile: improve docs & new default
Date: Mon, 08 Aug 2016 12:35:56 +0000
Message-ID: <17592.c238222385@nixpkgs.nixlore.dev>
In-Reply-To: <17592@nixpkgs.nixlore.dev>
References: <17592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17592#issuecomment-238222385
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[edit] too late :smile:  [/edit]
Changing the default value is an impacting change. Users will observe a behaviour change for their trackpad while nothing changed in their configuration.

May I suggest to change the option to a types.nullOr with an optionalString (just like cfg.accelSpeed for example)? Let the driver handle the default case, and the fallback to the second case. Use the option only to override the driver's decision.
