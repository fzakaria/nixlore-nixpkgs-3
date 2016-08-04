From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 18:22:49 +0000
Message-ID: <17460.c237639515@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237639515
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jasom I think that's a good summary, except the setuid sandbox _is_ installed (@obadz it is still included in the new version, right?) but won't have the setuid bit and so is useless. We'd have to move it out of the Nix store for it to work and possibly also patch chromium. Maybe @aszlig  knows more about how we could make chromium use a setuid sandbox at a custom location.
