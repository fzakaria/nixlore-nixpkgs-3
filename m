From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: switch-to-configuration script does not correctly add a boot entry when executed standalone
Date: Wed, 08 Sep 2021 11:17:48 +0000
Message-ID: <82851.c915147113@nixpkgs.nixlore.dev>
In-Reply-To: <82851@nixpkgs.nixlore.dev>
References: <82851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82851#issuecomment-915147113
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a wise decision to make `switch-to-configuration` mess with your system profiles.
You have to consider that you can run the `switch-to-configuration` of any previous generation, and when you run it again, it shouldn't be come the latest generation. It should stay the latest generation.

Wouldn't making this behavior more clear in `--help` be enough?
E.g. "make the profile with this configuration (if there is any) the boot default and active now"
