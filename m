From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Tue, 19 Oct 2021 11:36:19 +0000
Message-ID: <85039.rc731770274@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc693528235@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc693528235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r731770274
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vm-tools/default.nix b/pkgs/os-specific/linux/vm-tools/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "vm-tools";
> +  inherit (linux) version src;
> +
> +  makeFlags = [ "sbindir=${placeholder "out"}/bin" ];
> +
> +  preConfigure = "cd tools/vm";

yes, on lines that are more likely to become ugly in git diffs, i do use more newlines
which is why i found this suggestion rather inconsistent with the others by sandro, where they recommended a more condensed style on sections i feel are more in need of such separation

i do agree about not getting stuck on minutiae, but i've had enough PRs literally get a red mark
(which i assume indicates to potential substantial reviewers / mergers that they should wait until those changes arrive)
"changes requested" from sandro that i'm willing to spend some additional time defending my point of view

"be liberal in what you accept, and conservative in what you send"
i think that should apply here
i try to be strict about my own style, some leeway should be given in what style is acceptable

and i'd like to repeat what i've said on matrix before
if you're spending (what i can only gather from how persistent your suggestions are) a lot of time on style suggestions
i think that time would be better spent writing a style guide and pointing people to that, rather than making suggestions on every deviation from your style
