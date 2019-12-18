From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Wed, 18 Dec 2019 19:31:24 +0000
Message-ID: <75888.c567177223@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-567177223
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo, do you have any ideas about how to fix this? I'm wondering if maybe creating a mirrored, hard link, directory tree (similar to what `lndir` does but with hard links) in a temporary directory, and then running tar against that tree would address this issue. Or is there a better way?
