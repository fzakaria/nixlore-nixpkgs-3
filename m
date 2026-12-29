From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Tue, 29 Dec 2026 16:55:03 +0000
Message-ID: <429189.c8193007206@nixpkgs.nixlore.dev>
In-Reply-To: <429189@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#issuecomment-8193007206
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a bit of exploration to the point where I was frustrated by the paranoid access control Apple have implemented to forbid launching a macOS VM without a real user at the hardware.

I believe it could still be made to work using something that hooks into the user session to forward the capability to run VMs somehow, but the friction exceeded my pain threshold, as my usage of the platform is actually quite limited. 

Alternatively, one could take the `darwin` thing more literally and try to run their open source stuff, which could be sufficient for some use cases.

Afaict both directions are worth pursuing.
