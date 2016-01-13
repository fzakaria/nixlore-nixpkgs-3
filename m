From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapFirefox renames
Date: Wed, 13 Jan 2016 13:40:21 +0000
Message-ID: <12299.c171292677@nixpkgs.nixlore.dev>
In-Reply-To: <12299@nixpkgs.nixlore.dev>
References: <12299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12299#issuecomment-171292677
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR, `nix-env -u` will upgrade unwrapped browsers to the wrapped versions, which seems fine... but wrapped browsers will just remain silently without upgrade and installing will try to have _both_ versions in the environment. I'm afraid we can't really improve this without changing the way `nix-env -u` works.
