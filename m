From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos systemPackages: rework default outputs
Date: Tue, 02 Feb 2016 18:56:44 +0000
Message-ID: <12653.c178757787@nixpkgs.nixlore.dev>
In-Reply-To: <12653@nixpkgs.nixlore.dev>
References: <12653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12653#issuecomment-178757787
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this per-package `meta.outputsToInstall` shouldn't contain anything related to `man` or `info` but rather keep that in the `systemPackages` logic, since that would allow us to have a configuration option to disable man- or infopages and not install them in the first place.
