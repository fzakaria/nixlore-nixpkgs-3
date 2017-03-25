From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $PATH is incorrect when running fish in a nix-shell
Date: Sat, 25 Mar 2017 02:46:41 +0000
Message-ID: <18946.c289183354@nixpkgs.nixlore.dev>
In-Reply-To: <18946@nixpkgs.nixlore.dev>
References: <18946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18946#issuecomment-289183354
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed a very strange problem, potentially related, in NixOS 17.03. When I use fish as a login shell at a virtual console, I get a ton of errors and login hangs. I do not get this behavior when I open a terminal in the GUI. I also do not get this behavior if I disable my oh-my-fish profile— even if I then go on to source my OMF config manually after logging in at the virtual console.

The particular errors I see from OMF, though, are about binaries (system dependencies of my OMF plugins) being missing, which sounds very much like a path problem.

The [plugin](https://github.com/oh-my-fish/plugin-foreign-env) has had some changes since we last updated it.

I'm going to update our fish-foreign-env package right now and see where that takes us, as a start.
