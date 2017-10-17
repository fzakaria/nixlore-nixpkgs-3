From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireless interface not showing up for ralink usb
Date: Tue, 17 Oct 2017 15:03:28 +0000
Message-ID: <30422.c337261738@nixpkgs.nixlore.dev>
In-Reply-To: <30422@nixpkgs.nixlore.dev>
References: <30422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30422#issuecomment-337261738
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it shouldn't be on by default because that option requires the module to be enabled first, which in turn would require the module to be enabled always; a strategy that would need to a bloated kernel when applied consistently.

A better alternative would be for a way to turn options on only when their respective modules are enabled. in pseudo-code: `if module x is enabled then enable options X, Y, and Z`
