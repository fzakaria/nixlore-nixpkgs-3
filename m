From: "LiliDeng" <LiliDeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Azure image
Date: Wed, 06 Jan 2016 07:24:26 +0000
Message-ID: <3986.c169257026@nixpkgs.nixlore.dev>
In-Reply-To: <3986@nixpkgs.nixlore.dev>
References: <3986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3986#issuecomment-169257026
X-GitHub-Login: LiliDeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Phreedom 
Hi, 
I have a few questions to you about build azure nixos vhd/image, thanks!
1. I must run create-azure.sh against a nixos VM to build it, right?
1. How do you install azure-cli in nixos? I install it by source code. 
   $ nix-env -iA nixos.iojs
   $ nix-env -iA nixos.python
   $ nix-env --install wget-1.16.3
   $ nix-env --install make-1.0
   $ wget https://github.com/Azure/azure-xplat-cli/releases/download/v0.9.13-December2015/azure-cli.0.9.13.tar.gz
   $ mkdir azure-cli
   $ tar -xvf azure-cli.0.9.13.tar.gz -C ~/azure-cli
   $ cd ~/azure-cli
   $ npm install

If I install it by this command 
$ npm install azure-cli -g, firstly, will hit /nix/store is read-only issue, then I run mount -o remount,rw /nix/store, this issue resolved.
Secondly, I hit build error though make is installed, I add make location into $PATH, didn't work, seems it ran which command without output. 
gyp ERR! build error 
gyp ERR! stack Error: not found: make
gyp ERR! stack     at F (/nix/store/ihnlcv6i3q0yfm0kmipaq9svkl4w9kz0-iojs-3.0.0/lib/node_modules/npm/node_modules/which/which.js:72:28)
gyp ERR! stack     at E (/nix/store/ihnlcv6i3q0yfm0kmipaq9svkl4w9kz0-iojs-3.0.0/lib/node_modules/npm/node_modules/which/which.js:75:29)
gyp ERR! stack     at /nix/store/ihnlcv6i3q0yfm0kmipaq9svkl4w9kz0-iojs-3.0.0/lib/node_modules/npm/node_modules/which/which.js:83:16
gyp ERR! stack     at FSReqWrap.oncomplete (fs.js:82:15)
gyp ERR! System Linux 3.18.24
gyp ERR! command "/nix/store/ihnlcv6i3q0yfm0kmipaq9svkl4w9kz0-iojs-3.0.0/bin/iojs" "/nix/store/ihnlcv6i3q0yfm0kmipaq9svkl4w9kz0-iojs-3.0.0/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js" "rebuild" "--release"
gyp ERR! cwd /nix/store/ihnlcv6i3q0yfm0kmipaq9svkl4w9kz0-iojs-3.0.0/lib/node_modules/azure-cli/node_modules/streamline/node_modules/fibers
gyp ERR! node -v v3.0.0
gyp ERR! node-gyp -v v2.0.2
gyp ERR! not ok
