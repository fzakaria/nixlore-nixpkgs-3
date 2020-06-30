From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system/boot/initrd-openvpn: New openvpn options for initrd
Date: Tue, 30 Jun 2020 22:14:58 +0000
Message-ID: <63165.c652074700@nixpkgs.nixlore.dev>
In-Reply-To: <63165@nixpkgs.nixlore.dev>
References: <63165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63165#issuecomment-652074700
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I finally got time to update this PR and squashed the commits together.

 - I removed most options as they were unnecessary (adding additional files like certificates should be possible with `boot.initrd.secrets` directly, as the `internal`-attribute was removed recently there. Alternatively, you can inline them into the configuration)
   - Besides `enable`, there is only the option `configuration`, which expects a file path as a string (similar to `boot.initrd.network.ssh.hostKeys`)
   - Configuration is now always handled by `boot.initrd.secrets`, so there is only one place which decides whether files get into the store or not (depends on the bootloader)
   - It is not expected anymore to add `iproute /bin/ip` to the config - it will be appended automatically
 - The test now uses the python test infrastructure
   - First test: Checks whether booting with an invalid config breaks
   - Second test: Checks whether a valid configuration really works
