From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc looking for zoneinfo files in the wrong place; failing silently
Date: Thu, 25 Dec 2025 20:16:33 +0000
Message-ID: <65415.c3691715131@nixpkgs.nixlore.dev>
In-Reply-To: <65415@nixpkgs.nixlore.dev>
References: <65415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65415#issuecomment-3691715131
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was "fixed" in https://github.com/NixOS/nixpkgs/pull/150922 but that applies only to running systems; people (like me) using `nix`/`nixpkgs` atop another system will still have a glibc looking in the wrong place whenever we run `nix-shell`, for example. :(
