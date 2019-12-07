From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: do not replace path to zoneinfo.zip and mime.types
Date: Sat, 07 Dec 2019 23:34:03 +0000
Message-ID: <75013.c562896156@nixpkgs.nixlore.dev>
In-Reply-To: <75013@nixpkgs.nixlore.dev>
References: <75013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75013#issuecomment-562896156
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same thing is happening with the mime types. I suggest fixing that as well if we want full support outside of Nix.

Our side: https://github.com/NixOS/nixpkgs/blob/5a0be78562c7de3daa450ee2c4698842e8ff7f8c/pkgs/development/compilers/go/1.13.nix#L59-L61

Upstream code: https://github.com/golang/go/blob/da4d58587e0e4028ea384580053c3c455127e446/src/mime/type_unix.go#L19-L23

I'll wait for the second fix before merging to avoid rebuilding twice.
