From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver: assert that either desktop- or window manager is not "none"
Date: Wed, 18 Oct 2017 21:37:25 +0000
Message-ID: <30517.c337735430@nixpkgs.nixlore.dev>
In-Reply-To: <30517@nixpkgs.nixlore.dev>
References: <30517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30517#issuecomment-337735430
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I'm not using without a DM/WM, but I find it quite useful as a debug step sometimes to figure out if an issue is due to the window manager, or say a regression in X sometimes (and obviously knowing that can save a lot of time). Also helps with debugging say a video driver with not so good linux kernel support, since you can rule out potential effects of DM/WM. (And the NixOS generations feature makes this easy to test as well.) I'm not opposed to say some configuration option that allows this, since my use case is admittedly rare, I just don't want it to be impossible. Edit: That way, the user has explicitly made clear that they know what they're doing. And maybe the evaluation error could also mention that you would need to set an option for this, somehow?
