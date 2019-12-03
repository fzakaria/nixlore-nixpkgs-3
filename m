From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Tue, 03 Dec 2019 00:00:49 +0000
Message-ID: <67166.c560935812@nixpkgs.nixlore.dev>
In-Reply-To: <67166@nixpkgs.nixlore.dev>
References: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-560935812
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyball What you propose in https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-541277824 will enable infinite propagation of `__propagatedImpureHostDeps`. We probably should rename it to something else to underline the seriousness of this setting and to let users know that this is not the standard "propagated" logic.

I also wonder what kind of constraints we should set to put some limits on this. The only thing that comes to mind should not propagate through `nativeBuildInputs` (I guess, it should not propagate with any build-host-target offset change).
