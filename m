From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Mon, 06 Jun 2016 21:27:18 +0000
Message-ID: <9250.c224093760@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-224093760
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we let the dotfile management be handled in the following way:

Each generation of a Nix home directory consists of a union filesystem where the lower layer is generated entirely by Nix, and the upper layer contains user changes. These directories, union mounted, each get a store path. If there are any conflicts between the current upperdir and the next-generation lowerdir, Nix spits out an error and doesn't switch your home directory over to the new generation. Then we can either have home directories ordinarily be empty, and bind mount whole home directories (the union mounts) from the Nix store, or convert the home directory itself into a symlink, and for new generations of the home directory, point the link to the new fused home directory in the Nix store?
