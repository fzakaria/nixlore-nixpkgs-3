From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Sat, 24 Nov 2018 23:35:45 +0000
Message-ID: <50900.c441403713@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-441403713
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, but I have to disagree with you here. I don't think that we want to have packages that are not functional by default.

An important part of providing a functional and reproducible setup for any given package (or environment) is that you have explicitly defined dependencies and don't rely on any global state (which may happen, especially on non-NixOS systems with Nix as additional package manager in your case).

Instead I'd propose the following: we package `libcondordrmaa` for `nixpkgs` and use this as default (and ensure this by patching the sources accordingly). In case somebody wants to use a different (maybe proprietary) implementation, he can override the expression like this: `pythonPackages.drmaa.override { libcondordrmaa = proprietary_drmaa_impl; }`. We may even want to name the parameter `libdrmaa` and use `libcondordrmaa` as default value (this would be more descriptive IMHO).
