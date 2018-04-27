From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirect still broken in virt-viewer
Date: Fri, 27 Apr 2018 13:43:43 +0000
Message-ID: <39596.c384974009@nixpkgs.nixlore.dev>
In-Reply-To: <39596@nixpkgs.nixlore.dev>
References: <39596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39596#issuecomment-384974009
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be propagated to the profile you installed the package – if you added a package to `/run/current-system/sw` using `environment.systemPackages`, it would appear there as well. Obviously it does not help when running from other profiles (and it should not, for security reasons) but it works well for the system profile.
