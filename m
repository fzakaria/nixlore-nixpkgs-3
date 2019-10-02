From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 02 Oct 2019 16:42:12 +0000
Message-ID: <65041.c537579092@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-537579092
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased -- I assume that `cmakeUseConfigure = false;` just disables cmake configure, which is fine since pytorch is configured through `setup.py`. This might need to be disabled in the future if we start to use the [_Adjust Build Options_](https://github.com/pytorch/pytorch/tree/v1.2.0#adjust-build-options-optional) build instructions. I can't find any documentation on `cmakeUseConfigure`, though -- so this is all based on assumption.

The pytorch-world build and cachix push have been retriggered via https://github.com/stites/pytorch-world/commit/0f3af8e5160d15643186df2d3745dbdfb2c612e3. It would be nice to get this merged in. Ping  @thoughtpolice, @wavewave, @FRidh.
