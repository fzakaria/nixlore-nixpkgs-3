From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppCenter for Pantheon desktop with our Flatpak backend
Date: Wed, 09 Feb 2022 13:04:49 +0000
Message-ID: <70214.c1033739803@nixpkgs.nixlore.dev>
In-Reply-To: <70214@nixpkgs.nixlore.dev>
References: <70214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70214#issuecomment-1033739803
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that I am stupid and did not enable `services.packagekit.enable` in previous testing. 🤦

The (only) motivation of the patch is to prevent the non-working packagekit backend from blocking the flatpak backend functioning, after some testing I came to the conclusion that it should only be the case when `services.packagekit.enable` is not enabled.

I will make a pull request soon.
