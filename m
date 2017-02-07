From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Tue, 07 Feb 2017 08:06:32 +0000
Message-ID: <17106.c277928197@nixpkgs.nixlore.dev>
In-Reply-To: <17106@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#issuecomment-277928197
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Copying config files versus linking
The openafs server (the bosserver process, to be specific) checks access rights for some important configuration files and directories. It in particular wants write permissions to its own `/etc/openafs/server` directory and, of course, to /var/openafs. That's why, these directories cannot be served from the store.

Runtime changes to the server are also reflected through the configuration files (like adding a temporary server to the network, etc.), which is why the files have to be individually writable and cannot be served as links.

### Alternative approach to configuration
The only real configuration file (in the NixOS sense) is `/var/openafs/NetInfo`. The `/etc/openafs/server` directory is regarded as runtime data, and the server supports means to change these files remotely, as they have to be kept consistent between several servers in the same AFS cell. This also means, that it comes with its own tools to modify the files (namely the `bos` command). An alternative approach would be to completely ignore the configuration and leave it to the server. The NixOS approach to "purity" goes amiss here anyway, as the configuration is not dependent on this particular NixOS machine but on the position of the server inside the AFS cell.
