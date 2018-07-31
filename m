From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strelka: init 2.9.5
Date: Tue, 31 Jul 2018 23:16:38 +0000
Message-ID: <44250.c409398225@nixpkgs.nixlore.dev>
In-Reply-To: <44250@nixpkgs.nixlore.dev>
References: <44250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44250#issuecomment-409398225
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree in general, however in this case the awkward patch would still remain (albeit applied at a different time) as it is hardcoded into pyflow. It would obviate the need to recompile the file after the patch, though.

As for splitting out the packages in redist, some of them already do exist in nixpkgs. However, in the interest of reproducible science I'm hesitant to use this over the bundled code: when we write in a paper that strelka 2.9.5 was used to call variants, it should be as close to the release of Illumina as possible.

Is it preferable to split out the compilation of the redist packages as separate expressions in a let binding for the strelka package and then hack the cmake system to use these instead? I'm not sure this improves anything, it's just making nix build them instead of cmake.
