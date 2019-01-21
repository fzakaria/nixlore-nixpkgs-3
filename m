From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] nixos tests often fails due to timeouts, blocking channel updates
Date: Mon, 21 Jan 2019 02:01:03 +0000
Message-ID: <53935.c455926373@nixpkgs.nixlore.dev>
In-Reply-To: <53935@nixpkgs.nixlore.dev>
References: <53935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53935#issuecomment-455926373
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like reverting the serial backdoor did it.

  * In the other tests, no failures at connecting to the serial port *except* one where it looks like the timeout was legit.
  * [small had a bunch of good evals](https://hydra.nixos.org/job/nixos/unstable-small/tested#tabs-constituents)

This was backported to 18.09.

@hedning does it sound "fixed" enough for the current issue?

We might want to create a tracking issue to re-add the serial backdoor as an optional feature.
