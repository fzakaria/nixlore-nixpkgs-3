From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: set zfsSupport false by default
Date: Sat, 07 Oct 2017 14:53:45 +0000
Message-ID: <30192.c334940525@nixpkgs.nixlore.dev>
In-Reply-To: <30192@nixpkgs.nixlore.dev>
References: <30192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30192#issuecomment-334940525
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't it still potentially break existing systems, if some hasn't specified `boot.loader.grub.zfsSupport` in their NixOS configuration?

I would imagine you could set the default to something like:
````
config.fileSystems."/boot".fsType or null == "zfs" && config.fileSystems."/".fsType or null == "zfs";
````
and have it still work.
