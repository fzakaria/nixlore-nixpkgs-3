From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Wed, 25 Mar 2026 17:46:54 +0000
Message-ID: <73095.c4128535634@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-4128535634
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since people occasionally bring this bane back through new services, I propose to completely remove the systemd-udev-settle.service unit and replace it with a `udevadm settle` in the pre-start, this at least contains the insanity to the existing services. I'll open a PR soon.
