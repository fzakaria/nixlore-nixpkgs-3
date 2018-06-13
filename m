From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio requires KVM?
Date: Wed, 13 Jun 2018 07:09:26 +0000
Message-ID: <41703.c396837008@nixpkgs.nixlore.dev>
In-Reply-To: <41703@nixpkgs.nixlore.dev>
References: <41703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41703#issuecomment-396837008
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

android-studio builds a usernamespace that provides needed libraries in /usr/bin and /usr/lib using this function: https://nixos.org/nixpkgs/manual/#sec-fhs-environments
This means that inside android-studio you can use all elf binaries unpatched.
