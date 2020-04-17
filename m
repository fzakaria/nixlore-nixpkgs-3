From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM, test-driver: disable vmx cpu feature for guest vm
Date: Fri, 17 Apr 2020 05:37:51 +0000
Message-ID: <83920.c615053052@nixpkgs.nixlore.dev>
In-Reply-To: <83920@nixpkgs.nixlore.dev>
References: <83920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83920#issuecomment-615053052
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across this issue while trying to build a singularity container under nixos-unstable.
I am running NixOS in a Virtualbox VM, with Windows as the host. To build the singularity container, I used nix build on a .nix file with a pinned version of nixpkgs.

I had the issue described in issuse #85394 
I cherry picked commits with "host,-vmx", and had the same issue.
Reverting to "kvm64" worked.
