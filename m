From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot due to dhcpcd (tracking issue)
Date: Wed, 26 Aug 2020 19:01:17 +0000
Message-ID: <60900.c681064818@nixpkgs.nixlore.dev>
In-Reply-To: <60900@nixpkgs.nixlore.dev>
References: <60900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60900#issuecomment-681064818
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those services come from: `modules/tasks/network-interfaces-scripted.nix`.
I think they just setup static network interfaces, which is usually fine for `network.target` and should just wait for local network interfaces to be present rather than waiting for external dhcp requests. Also see: https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/
