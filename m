From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: 4.0.3 -> 4.1.0
Date: Mon, 20 Jan 2020 08:28:21 +0000
Message-ID: <78056.c576162554@nixpkgs.nixlore.dev>
In-Reply-To: <78056@nixpkgs.nixlore.dev>
References: <78056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78056#issuecomment-576162554
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@makefu I have done OTA but only with a custom domain and proper DNS resolution in place (so no MDNS). I can try and possibly fix this in the evening.

However, according to `sendto(3)`, this function shouldn't return `ENOKEY`. I have found some references to Wireguard, though. Possibly esphome is trying to send multicast packets via a local Wireguard interface but there is no peer with the multicast address as allowed IP.
