From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 29 Oct 2019 12:01:59 +0000
Message-ID: <72029.rc340034086@nixpkgs.nixlore.dev>
In-Reply-To: <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r340034086
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,120 @@
> [...]
> +  cfg = config.security.tpm2;
> +
> +  # This snippet is taken from tpm2-tss/dist/tpm-udev.rules, but modified to allow custom user/groups
> +  # The idea is that the tssUser is allowed to acess the TPM and kernel TPM resource manager, while
> +  # the tssGroup is only allowed to access the kernel resource manager
> +  # Therefore, if either of the two are null, the respective part isn't generated
> +  udevRules = tssUser: tssGroup: ''
> +    ${lib.optionalString (tssUser != null) ''KERNEL=="tpm[0-9]*", MODE="0660", OWNER="${tssUser}"''}

Since this function is only used once, I'd remove the arguments and use `cfg.tss{User,Group}` directly in it
