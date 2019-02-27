From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodiPlugins: init vfs.{sftp, libarchive}
Date: Wed, 27 Feb 2019 18:44:56 +0000
Message-ID: <56467.c467981916@nixpkgs.nixlore.dev>
In-Reply-To: <56467@nixpkgs.nixlore.dev>
References: <56467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56467#issuecomment-467981916
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done the following to test:
- Built all addons locally
- Built kodi with the following config
```
nix-build -E 'with (import ./.{ config = { kodi = { enableVFSSFTP = true; enableVFSRAR = true; enableVFSLibarchive = true;  };  };  }); kodi'
```
- enabled the addons within the application

However I didn't test if I could actually use these addons.
For me to merge this I need at least some sort of verification that they're actually usable.
