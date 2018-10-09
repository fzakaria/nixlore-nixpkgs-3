From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-optimise: do not run in container
Date: Tue, 09 Oct 2018 15:44:42 +0000
Message-ID: <48098.c428244260@nixpkgs.nixlore.dev>
In-Reply-To: <48098@nixpkgs.nixlore.dev>
References: <48098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48098#issuecomment-428244260
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overhead I'm (sometimes) interested in isn't in CPU but in disk IO.  I think the constant queries into the huge `/nix/store/.links/` directory was the cause of that major slow-down I experienced.  (One probe per new file in nix store, and unlink and link op.)  EDIT: this may depend on the FS used, as having so many files inside a single directory isn't a norm; stratifying it might help (think `.git/objects/`).
