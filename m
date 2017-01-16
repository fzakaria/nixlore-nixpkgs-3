From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pam: Support Google Authenticator for OTPs
Date: Mon, 16 Jan 2017 16:17:12 +0000
Message-ID: <21930.rc96262204@nixpkgs.nixlore.dev>
In-Reply-To: <21930.r16839549@nixpkgs.nixlore.dev>
References: <21930@nixpkgs.nixlore.dev> <21930.r16839549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21930#discussion_r96262204
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -253,6 +267,8 @@ let
>                "auth sufficient ${pkgs.pam_u2f}/lib/security/pam_u2f.so"}
>            ${optionalString cfg.usbAuth
>                "auth sufficient ${pkgs.pam_usb}/lib/security/pam_usb.so"}
> +          ${optionalString cfg.googleAuth
> +              "auth required ${pkgs.googleAuthenticator}/lib/security/pam_google_authenticator.so"}

AFAIK, this won't work due to `pam_deny.so` being `required` a little farther down the stack.
I've been putting off on making this PR myself until I got around to cleaning up our PAM module, as I don't think `requisite`, `sufficient`, or `optional` work here either.
(Specifically, we want this to work in the case someone has configured e.g 3FA for SSH - regular SSH authentication, then Google Authenticator, then something else).
