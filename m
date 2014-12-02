From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bridge networking fails in tests
Date: Tue, 02 Dec 2014 22:18:59 +0000
Message-ID: <5204.c65316028@nixpkgs.nixlore.dev>
In-Reply-To: <5204@nixpkgs.nixlore.dev>
References: <5204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5204#issuecomment-65316028
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the testing libraries automatically defining ips for the vlan interfaces. Just override eth2 to not have ips.
`networking.interfaces.eth2.ip4 = mkOverride 0 [ ];`
