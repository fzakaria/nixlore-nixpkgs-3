From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support patching nixpkgs
Date: Tue, 23 Apr 2019 09:55:34 +0000
Message-ID: <59990.c485736188@nixpkgs.nixlore.dev>
In-Reply-To: <59990@nixpkgs.nixlore.dev>
References: <59990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59990#issuecomment-485736188
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I liked @volth idea of having a separate `fix` function which applies a list of patches to a source directory. So I added this function to `trivaial-builders.nix` but gave it the more descriptive name: `applyPatches`.

I also decided to move the patching code to `./default.nix` instead of having it in a separate file. I believe it's a bit cleaner this way.
