From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The result of (nixos-install && nixos-enter) lacks the /tmp directory
Date: Fri, 16 Nov 2018 05:34:29 +0000
Message-ID: <39140.c439287311@nixpkgs.nixlore.dev>
In-Reply-To: <39140@nixpkgs.nixlore.dev>
References: <39140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39140#issuecomment-439287311
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai The seed is packed into a squashfs image which is transferred to the target system. Then a script is run which mounts the image, chroots into it, rsyncs the seed onto the target system's root, and finally chroots the second time into the root to run `nixos-rebuild boot`.
