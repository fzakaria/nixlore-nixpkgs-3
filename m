From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow (possible infinite recursion) depending on type of git checkout
Date: Fri, 22 Jun 2018 19:31:53 +0000
Message-ID: <42379.c399557806@nixpkgs.nixlore.dev>
In-Reply-To: <42379@nixpkgs.nixlore.dev>
References: <42379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-399557806
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I also occasionally encountered this but did not connect it with git.

Maybe it has something to do with how `nixos-version` is generated:

https://github.com/NixOS/nixpkgs/blob/5ac6ab091a4883385e68571425fb7fef4d74c207/nixos/modules/installer/tools/nixos-rebuild.sh#L314-L323

https://github.com/NixOS/nixpkgs/blob/5ac6ab091a4883385e68571425fb7fef4d74c207/nixos/modules/installer/tools/get-version-suffix#L17
