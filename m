From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxmac fails to build due to missing CF functions
Date: Tue, 09 Oct 2018 18:27:17 +0000
Message-ID: <48065.c428299700@nixpkgs.nixlore.dev>
In-Reply-To: <48065@nixpkgs.nixlore.dev>
References: <48065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48065#issuecomment-428299700
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `wxWidgets` source, it doesn't look like those functions are really used in any essential way. If you look at who calls `wxMacPathToFSRef`, it doesn't really seem to be used anywhere much, and `wxMacFSRefToPath` is used to set some icons. Or vice versa, but either way doesn't seem like it would be hard to patch out.
