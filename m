From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compile kernel with retpoline GCC support
Date: Mon, 29 Jan 2018 18:37:28 +0000
Message-ID: <34383.c361342602@nixpkgs.nixlore.dev>
In-Reply-To: <34383@nixpkgs.nixlore.dev>
References: <34383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34383#issuecomment-361342602
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another [impact assessment](https://access.redhat.com/articles/3307751) by RedHat.
 
@Baughn: The compiler upgrade triggers retpoline, and that's a surprise performance regression yes. However users can disable it setting "RETPOLINE n" in their kernelPlatform.kernelExtraConfig. I would not expose more knobs and argue that this sticks to the tradition that no other performance relevant kernel knobs are exposed as extra knobs, see [common-config.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix).

On the fact that this is a surprise regression, I'd say that I take that over a surprise vulnerability any day, and that with the mechanisms above versatile users can disable it. The only question is whether we should document CONFIG_RETPOLINE more extensively but also [the nixos manual](https://nixos.org/nixos/manual/index.html#sec-kernel-config) is not making any recommendations on kernel configurations, so I am not sure where to put such any remarks. Release notes for 18.03 seem most appropriate. I have no good suggestion for a 17.09 backport though.
