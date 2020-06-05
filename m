From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Fri, 05 Jun 2020 19:23:00 +0000
Message-ID: <88517.rc436119204@nixpkgs.nixlore.dev>
In-Reply-To: <88517.rc435849231@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.rc435849231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r436119204
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/default.nix b/nixos/modules/programs/command-not-found/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +  postInstall = ''
> +    strip $out/bin/command-not-found
> +  '';
> +
> +  buildInputs = [ sqlite ];
> +  nativeBuildInputs = [ pkg-config ];
> +  cargoSha256 = "13q61bb4b1q40g424pbssyp3ln79q1a33vmyz9s9wlqnac34cibd";

I've made an issue to track this #89563
Please comment or edit if you have anything to add. I haven't been packaging rust (or anything for that matter) using nix for very long so not many issues or alternatives pop to mind. :slightly_smiling_face:
