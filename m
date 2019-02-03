From: "allowthere" <allowthere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: 1.11.4 -> 1.11.5
Date: Sun, 03 Feb 2019 09:11:16 +0000
Message-ID: <54658.c460035356@nixpkgs.nixlore.dev>
In-Reply-To: <54658@nixpkgs.nixlore.dev>
References: <54658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54658#issuecomment-460035356
X-GitHub-Login: allowthere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated nixos (nixos-version shows 18.09.2096.2ff7ef373e5), and noticed that `go version` is still returning `go version go1.11.4 linux/amd64`.

The reason for this is that `which go` returns:

     /nix/var/nix/profiles/default/bin/go`, which contains `exec -a "$0" "/nix/store/jjgbr7nwdhp68zl550w6a8jhgx19lx3a-go-1.11.5/share/go/bin/.go-wrapped"  "${extraFlagsArray[@]}" "$@"`

By the name, `go-1.11.5` should be go-1.11.5, not 4, but `/nix/store/jjgbr7nwdhp68zl550w6a8jhgx19lx3a-go-1.11.5/share/go/bin/go version` returns go version go1.11.4 linux/amd64.

The thing is, I _do_ have go 1.11.5. For example, `/nix/store/1ph1ncwid9fdksqrz7rp49vgp0lh7623-system-path/bin/go version` returns 1.11.5. 

Is there something wrong in my patch, or is there something more that needs to be done on the client end?
