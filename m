From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.azureImage does not exist
Date: Mon, 27 Apr 2020 09:17:39 +0000
Message-ID: <86005.c619848859@nixpkgs.nixlore.dev>
In-Reply-To: <86005@nixpkgs.nixlore.dev>
References: <86005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86005#issuecomment-619848859
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only way this could happen is if your environment `<nixpkgs>` is older than what you have at `~/nixpkgs/` (which would be likely if you just install `nix` on ubuntu quickly and happened to clone newer nixpkgs into `~/nixpkgs`.

This PR will fix this by using the parent nixpkgs to build the example image by default, rather than reaching into whatever `<nixpkgs>` might be. I've sent it as a standalone PR so we can get it in ASAP. It's here: https://github.com/NixOS/nixpkgs/pull/86113

BTW: if you run a certain-sized VM and add yourself to the `kvm` group, you will be able to use kvm to build the image. It will greatly speed up the process of creating the image.
