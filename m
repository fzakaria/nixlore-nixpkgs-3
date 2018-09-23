From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers-restart_networking test fails
Date: Sun, 23 Sep 2018 16:03:00 +0000
Message-ID: <47210.c423826924@nixpkgs.nixlore.dev>
In-Reply-To: <47210@nixpkgs.nixlore.dev>
References: <47210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47210#issuecomment-423826924
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand step 2. Why restart the entire networking setup because one address has changed? But we can't just revert 07e0c0e0a2f237639600f2a0d62f6eac748b1e6e because that it fixed a nixops bug https://github.com/NixOS/nixops/issues/640 unrelated to bridge interfaces.

As a hack, we could skip deleting the bridge if a container veth is still associated with it.
