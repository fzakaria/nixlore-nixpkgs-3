From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.datatable: fix darwin build
Date: Wed, 31 Jul 2019 16:58:54 +0000
Message-ID: <65613.c516933818@nixpkgs.nixlore.dev>
In-Reply-To: <65613@nixpkgs.nixlore.dev>
References: <65613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65613#issuecomment-516933818
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We may be able to edit/remove the buildInputs addition. Nix should be able to detect that there are store paths. Are you able to run this package with a normal workload?

I have not tried doing that. It was failing for me due to the lack of `shutil` and I noticed that it was attempting to copy native binaries to the build directory which useless anyway.
