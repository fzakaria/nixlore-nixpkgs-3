From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutagen doesn't install mutagen agents
Date: Wed, 08 Jul 2020 00:29:47 +0000
Message-ID: <81219.c655209636@nixpkgs.nixlore.dev>
In-Reply-To: <81219@nixpkgs.nixlore.dev>
References: <81219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81219#issuecomment-655209636
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, setting up the cross-compilation would not be trivial so the nix derivation must download the prebuilt agents binaries from somewhere while still being able to build the agent on the platform it is running on. I see three possibilities: 

1. (No changes on the mutagen side). Nix derivation downloads the full mutagen release and extracts `mutagen-agents.tar.gz`.
2. Add the version number to the `mutagen-agents.tar.gz` and add it to the downloads. The nix derivation would just download it.
3. Provide the individual downloads for the agents similarly to `agent_linux_amd64_v0.12.0-alpha1.tar.gz` for all the platforms and have the nix derivation create the `mutagen-agents.tar.gz` itself. That way it would be very easy to even parametrize it to only download the agents the user wants and the nix derivation would supply the binary for the platform it is running on.
