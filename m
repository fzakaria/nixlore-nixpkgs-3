From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kde-frameworks-5.3.0 / plasma-5.0.2
Date: Thu, 23 Oct 2014 17:04:50 +0000
Message-ID: <4459.c60272295@nixpkgs.nixlore.dev>
In-Reply-To: <4459@nixpkgs.nixlore.dev>
References: <4459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4459#issuecomment-60272295
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I have now for overrides is essentially the same as (how I understand) the `xorg` expressions work. I have a shell script for downloading and hashing sources that builds a `manifest.nix`. Then, I have some Nix code for generating package and attribute names and expressions based on `manifest.nix`. I want to keep the manifest and dependency information separate, so I'm working on another tool to generate `dependencies.nix`. I'll map names on the Nix side. I'm trying to keep all the KDE-specific things on the Nix side, because I don't think we have very good tools for handling package collections like this _in general_ (yet, anyway).
