From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-interfaces: Add the ability to create bond devices
Date: Mon, 30 Dec 2013 13:22:15 +0000
Message-ID: <1432.c31345396@nixpkgs.nixlore.dev>
In-Reply-To: <1432@nixpkgs.nixlore.dev>
References: <1432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1432#issuecomment-31345396
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the better way to watch for an interface to show up is probably to use systemd itself.
There will be a (automatically created) unit for it that "starts".
By making a unit for the remainder of the script and declaring wantedBy the-interface.unit on it, it will be pulled in when the interface springs up.

However, I don't think your poller/spinner hurts so it keeps things simpler.
Unless there's a possibility where the interface does not come up and the unit waits forever.
