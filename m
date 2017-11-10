From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity: update to 2.4
Date: Fri, 10 Nov 2017 11:43:24 +0000
Message-ID: <31343.c343452454@nixpkgs.nixlore.dev>
In-Reply-To: <31343@nixpkgs.nixlore.dev>
References: <31343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31343#issuecomment-343452454
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also done a bit more on this, take a look at my branch (https://github.com/jbedo/nixpkgs/tree/singularity-2.4). I have an extra patch now to remove some of the environment code, which is necessary when running singularity within a vm (e.g., like how I implemented singularity-tools). Building images with singularity-tools, which in tern uses "singularity image.create" and "singularity image.import" all work fine, as does "singularity shell" and "singularity run".

I hadn't tested "singularity build" in my branch, which is why I haven't discovered the extra dependencies you have. I don't wrap action_argparser.sh, it doesn't override PATH nor execute anything outside of singularity. I did have to explicitly patch a few hard coded paths, but not a whole lot yet.

As for suid binaries, I've been meaning to write a singularity option for configuration.nix that takes care of the appropriate suid permissions, that can wait until after we figure out this upgrade.
