From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make mkDerivation lazier
Date: Tue, 17 Nov 2015 16:44:27 +0000
Message-ID: <11094.c157426946@nixpkgs.nixlore.dev>
In-Reply-To: <11094@nixpkgs.nixlore.dev>
References: <11094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11094#issuecomment-157426946
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314: this isn't just about Hydra. We also have `nix-env -qa` that lists "available packages", and it seems precisely the same problem &ndash; we want to get every package except those that are filtered by some condition that we set, e.g. depending on something with unfree license.
