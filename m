From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msr-tools: nixos module to avoid CPU throttling
Date: Thu, 02 May 2019 02:25:56 +0000
Message-ID: <29764.c488535895@nixpkgs.nixlore.dev>
In-Reply-To: <29764@nixpkgs.nixlore.dev>
References: <29764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29764#issuecomment-488535895
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it like this:
The module itself belongs in `nixpkgs`, as it is a convenient way to use `msr-tools`.
But if we're going to add more hardware specific settings like `machineConfigs.dell_latitude_e6x00` that belongs in `nixos-hardware`. Maybe we could offload that part to the hardware repo.
If we had to choose between either repos, I'd keep it here - because it can be used without hardware presets.

I also think the graveness of this option should be conveyed in the option name itself.
