From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot due to dhcpcd (tracking issue)
Date: Wed, 26 Aug 2020 19:50:55 +0000
Message-ID: <60900.c681089040@nixpkgs.nixlore.dev>
In-Reply-To: <60900@nixpkgs.nixlore.dev>
References: <60900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60900#issuecomment-681089040
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the noise, I realized the issue was I had a line `interfaces.eth0.useDHCP = true;` even though this is a laptop and only has `eth0` when ethernet is plugged in. So it waits for `eth0` to appear and times out on every boot. Removing that fixed the problem.
