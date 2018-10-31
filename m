From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinc: remove unnecessary networking.interfaces
Date: Wed, 31 Oct 2018 16:00:19 +0000
Message-ID: <48682.c434744518@nixpkgs.nixlore.dev>
In-Reply-To: <48682@nixpkgs.nixlore.dev>
References: <48682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48682#issuecomment-434744518
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way it works with `network.interfaces` is very broken at the moment. We definitely need a better solution for this. At the moment it adds a device dependencies that just times out. In some setups there are even race condition between our network management creating the interface which leads to tinc failing to start.
