From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: fix equality testing
Date: Wed, 28 Mar 2018 08:14:59 +0000
Message-ID: <37928.rc177669740@nixpkgs.nixlore.dev>
In-Reply-To: <37928.rc177613458@nixpkgs.nixlore.dev>
References: <37928@nixpkgs.nixlore.dev> <37928.rc177613458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37928#discussion_r177669740
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
> @@ -19,7 +19,7 @@ let makeDeps = dependencies:
>        echo_build_heading() {
>         start=""
>         end=""
> -       if [[ x"${colors}" -eq x"always" ]]; then
> +       if [[ x"${colors}" = x"always" ]]; then

I have absolutely no idea - I made the minimal changes to make it work. I'm not very good at bash.
