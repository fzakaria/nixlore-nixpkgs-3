From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: pptp in NetworkManager requires kernel module nf_conntrack_pptp, which is not present by default
Date: Sun, 25 Mar 2018 20:35:44 +0000
Message-ID: <30756.c376001332@nixpkgs.nixlore.dev>
In-Reply-To: <30756@nixpkgs.nixlore.dev>
References: <30756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30756#issuecomment-376001332
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just reverted #37714 and it builds and works without trouble. Note that you have to set networking.firewall.connectionTrackingModules to at least [ "pptp" ]. No idea why was it removed just so simply, could someone please check if it works that way too?
