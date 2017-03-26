From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix store path copying in Google Compute Engine image build
Date: Sun, 26 Mar 2017 23:40:13 +0000
Message-ID: <24264.c289326010@nixpkgs.nixlore.dev>
In-Reply-To: <24264@nixpkgs.nixlore.dev>
References: <24264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24264#issuecomment-289326010
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given @clefru's comment [here](https://github.com/NixOS/nixops/issues/590#issuecomment-288738666) —

> […] the kernel used during the QEMU build phase will corrupt data when talking to /nix/store via 9p. You suffer from this bug if your "cp" command complains about hard-links in /nix/store.

— it seems my patch here was only fixing a symptom without addressing the underlying problem?
