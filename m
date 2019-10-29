From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 29 Oct 2019 21:18:49 +0000
Message-ID: <72029.rc340330806@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc340034086@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc340034086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r340330806
X-GitHub-Login: lschuermann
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

I think this function is complicated enough (or at least not very easy to read). Having user and group configurable, I'd _really_ like to insist on having this separate, even if it's just for reducing the visual complexity of the config section.
