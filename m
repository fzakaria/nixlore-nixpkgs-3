From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add 'namespace' option to set interface netns
Date: Sat, 18 May 2019 13:02:48 +0000
Message-ID: <60983.c493675579@nixpkgs.nixlore.dev>
In-Reply-To: <60983@nixpkgs.nixlore.dev>
References: <60983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60983#issuecomment-493675579
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick look at this indicates that you've changed all the commands to run in a target named-namespace instead of the current namespace. Usually the appeal of namespace stuff with WireGuard is to create the device in one namespace and then move it into another, so that the listening socket lives in one while the interface lives in the other. I think that's what you have going on here? But perhaps you want to generalize it so that the creation happens in a designated namespace too? `socketnamespace`, `interfacenamespace`, and then you ensure the creation happens in the right place and is moved to another place?
