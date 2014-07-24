From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use XQuartz on Darwin
Date: Thu, 24 Jul 2014 17:46:01 +0000
Message-ID: <3101.c50052617@nixpkgs.nixlore.dev>
In-Reply-To: <3101@nixpkgs.nixlore.dev>
References: <3101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3101#issuecomment-50052617
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OpenGL version string: 2.1 NVIDIA-8.24.13 310.90.9.05f01

Yes, looks like it's picking the system driver.

I'm quite confident that linux is unaffected by this (just added -p to mkdir in xkeyboardconfig), but I have no idea about what it can break on darwin (and I never had any darwin). I think it might be best to create a separate darwin-only jobset for this on Hydra, so at least builds are tested and binaries provided for potential testers, before actually merging. I have no Hydra permissions to do this, however. @shlevy: still interested in darwin?
