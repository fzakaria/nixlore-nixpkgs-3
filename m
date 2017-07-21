From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Stage 1 error : could not insert 'crc32c_intel': No such device
Date: Fri, 21 Jul 2017 10:52:44 +0000
Message-ID: <25734.c316971244@nixpkgs.nixlore.dev>
In-Reply-To: <25734@nixpkgs.nixlore.dev>
References: <25734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25734#issuecomment-316971244
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, Btrfs needs `crc32c` which tries to load `crc32c_intel` if it detects an Intel CPU without checking if this CPU supports SSE 4.2. So, this would probably need fixing upstream and should have been only a warning in first place as it fallbacks to `crc32c_generic` anyway.
