From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add AMDGPU-PRO driver
Date: Wed, 28 Sep 2016 23:10:05 +0000
Message-ID: <18861.c250327897@nixpkgs.nixlore.dev>
In-Reply-To: <18861@nixpkgs.nixlore.dev>
References: <18861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18861#issuecomment-250327897
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I updated it according to your comments.

I also noticed that the binary replacement (using perl) was fragile, and for the 32-bit libs it was writing past the end of the string.

I switched it to just replace /usr/lib/? with /run/lib/? (with an assert that the lengths match) and added an activation script to create those symlinks.  I'm not really happy with this, but I'm not sure of a less hacky way to do it.
