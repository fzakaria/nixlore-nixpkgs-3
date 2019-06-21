From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry 'nixpkgs' does not exist, ignoring
Date: Fri, 21 Jun 2019 11:25:04 +0000
Message-ID: <63602.c504391788@nixpkgs.nixlore.dev>
In-Reply-To: <63602@nixpkgs.nixlore.dev>
References: <63602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63602#issuecomment-504391788
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it looks like you are running into multiple issues:

- Your distribution does not allow unpriviliged user namespaces. 
  - This can be enabled using a sysctl command: `sudo sysctl -w kernel.unprivileged_userns_clone=1`
  - Take a look at https://github.com/NixOS/nix/issues/2633
- Your environment variables are not set up properly
  - Try exporting NIX_PATH="nixpkgs=https://github.com/NixOS/nixpkgs/archive/release-19.03.tar.gz" or similar in your shell's rc script
