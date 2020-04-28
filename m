From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman packaging impurities
Date: Tue, 28 Apr 2020 20:36:37 +0000
Message-ID: <86245.c620840907@nixpkgs.nixlore.dev>
In-Reply-To: <86245@nixpkgs.nixlore.dev>
References: <86245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86245#issuecomment-620840907
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm im not sure how I feel about this.

Podman is agnostic of container runtime for example. So it not having a path to either runc or crun is a feature.

But conmon should probably be referenced by nix path yes. And utillinux too.

We could perhaps default to runc runtime and let people opt to crun?
