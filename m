From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Mon, 08 Mar 2021 23:07:50 +0000
Message-ID: <69414.c793154522@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-793154522
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On https://github.com/Ma27/nixpkgs/tree/networkd-containers I've now implemented a first attempt to reload containers by activating new config (basically `ExecReload` does a `switch-to-configuration`).

I've also implemented a demo for MACVLANs in the current VM test as this feature also exists on the current implementation. I decided against writing an abstraction for it (mainly because I'd have to make too many assumption which rendered the abstraction useless). I don't consider this a big deal since one of the goals of the new implementation is to use the actual systemd API as much as possible, so as it can be seen in the VM test, the configuration doesn't really need another abstraction on top. If someone's interested in more context, I left a longer comment in the VM for it one my dev branch.

The next step would be to get an RFC ready.... Don't expect an actual result here until at least April since I'm also planning to attend some more university exams.
