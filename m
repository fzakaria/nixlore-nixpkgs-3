From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Thu, 09 Apr 2020 12:39:25 +0000
Message-ID: <72394.c611505248@nixpkgs.nixlore.dev>
In-Reply-To: <72394@nixpkgs.nixlore.dev>
References: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394#issuecomment-611505248
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should disable the automatic usage of the upstream systemd unit, defined here:

https://github.com/NixOS/nixpkgs/blob/972748bc311ba1193f9a409658328ad36c7f24ee/pkgs/os-specific/linux/mdadm/default.nix#L14-L15

Because it is seems to be not even very correct (for our use cases): It does not get started as part of `multi-user.target`, so it is not run on `switch-to-configuration` or `nixops deploy`. For an important alerting service like mdadm, that is bad.

Also does anybody know what the `NIXOS=1` does? Edit: that's in the patch [here](https://github.com/NixOS/nixpkgs/blob/972748bc311ba1193f9a409658328ad36c7f24ee/pkgs/os-specific/linux/mdadm/no-self-references.patch#L76).
