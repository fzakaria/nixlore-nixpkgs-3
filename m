From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Sat, 25 Apr 2020 20:57:46 +0000
Message-ID: <85744.rc415142719@nixpkgs.nixlore.dev>
In-Reply-To: <85744.rc415126721@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.rc415126721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r415142719
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A modernized DOS emulator";
> +    homepage = "https://github.com/dreamer/dosbox-staging";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ joshuafern ];
> +    platforms = platforms.unix;

@dreamer Thanks a lot for coming. I'm not very familiar with the DOSBox family so your input is very welcome.

In my vision for this derivation, `dosbox-staging` is the canonical command to invoke dosbox-staging and `dosbox` is aliased to it if possible. In case both derivations are deployed, upstream takes `dosbox`, but dosbox-staging is still accessible. That being said, that might be excessive patching on my part.

Would it make sense at all for someone to want to have both DOSBox and dosbox-staging side-by-side? If not, then I'll retract that. Can they share `$XDG_CONFIG_HOME/dosbox` or do they clash?
