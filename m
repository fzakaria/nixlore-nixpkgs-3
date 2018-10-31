From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinc: remove unnecessary networking.interfaces
Date: Wed, 31 Oct 2018 23:28:14 +0000
Message-ID: <48682.c434881875@nixpkgs.nixlore.dev>
In-Reply-To: <48682@nixpkgs.nixlore.dev>
References: <48682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48682#issuecomment-434881875
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I also had problems when networkd was not managing tun interfaces. Correct me if I am wrong here. The difference was that I did not notice the bug adding ip addresses with network.interfaces as in my case networkd would set the link in an up state. I hope we find a solution where `network.interfaces` would just do that without waiting forever for a tun interface to appear or racing with tinc to create a tun interface.
