From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-management: Don't enable acpid.
Date: Mon, 17 Mar 2014 13:41:46 +0000
Message-ID: <1962.c37815875@nixpkgs.nixlore.dev>
In-Reply-To: <1962@nixpkgs.nixlore.dev>
References: <1962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1962#issuecomment-37815875
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we should keep acpid enabled but make it passive by default, not invoking any actions. This way the NVIDIA driver will still be able to receive its ACPI events (until it's ported to systemd).
