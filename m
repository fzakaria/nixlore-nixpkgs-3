From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sile: Init at 0.9.4
Date: Tue, 07 Feb 2017 21:50:26 +0000
Message-ID: <22525.c278152037@nixpkgs.nixlore.dev>
In-Reply-To: <22525@nixpkgs.nixlore.dev>
References: <22525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22525#issuecomment-278152037
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you using packaging an unreleased version then the name should be "sile-unstable-2017-01-25", see the [package naming](https://nixos.org/nixpkgs/manual/#sec-package-naming) section of the Nixpkgs manual.

Also, having hash as version will not work. Firstly, it is possible that the hash will start with a letter and then the version extraction will not work. I.e., a hypothetical name "sile-ac3884" will result in Nix thinking the name is "sile-ac3884" and that there is no version part. Secondly, Nix will not be able to determine whether one version is greater than another, a later release may have a hash starting with a lower digit than the previous release; this would cause `nix-env -u` to not work as expected.

Edit: And I agree with @vbgl, unless there is a strong reason otherwise we should package released versions.
