From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 01:03:11 +0000
Message-ID: <48637.rc226141262@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc226135364@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc226135364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226141262
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/elementary-greeter/default.nix b/pkgs/desktops/elementary/elementary-greeter/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    lightdm
> +    mutter
> +    wingpanel-with-indicators
> +  ];
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://copr-dist-git.fedorainfracloud.org/cgit/decathorpe/elementary-nightly/pantheon-greeter.git/plain/00-disable-gsettings.patch";

I probably should drop this patch since I'm actually using a patched settings-daemon that has those gsettings.
