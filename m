From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchipfs: draft
Date: Mon, 06 Nov 2017 00:20:31 +0000
Message-ID: <18296.c342018254@nixpkgs.nixlore.dev>
In-Reply-To: <18296@nixpkgs.nixlore.dev>
References: <18296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18296#issuecomment-342018254
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan 
I'm not an expert on the IPFS technology, but I think using ```ipget``` in ```fetchipfs``` feasible. There are however arguments against doing that. My biggest concern is that ```ipget``` has many dependencies and it would require for ```go``` infrastructure in nixpkgs to be in working state at all times for ```fetchipfs``` to work. There is also issue that ```ipget``` only leeches and never seeds, which might be slightly harmful to the IPFS network. Using fallback to a public gateway doesn't seem as such a bad idea to me, as it requires no extra dependency. If reliability is a concern, we could have a list of gateways implemented similarly to mirrors in ```nixpkgs.fetchurl```.

**edit**: Another thing is that to build ```ipget``` they use ```gx```/```gx-go``` build system which also tries to use local IPFS daemon and falls back to the public gateway. https://github.com/whyrusleeping/gx/blob/8c59fe068225a38dc315a80543570a3ba9091da0/README.md#requirements
