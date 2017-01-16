From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pam: Support Google Authenticator for OTPs
Date: Mon, 16 Jan 2017 16:41:52 +0000
Message-ID: <21930.rc96267145@nixpkgs.nixlore.dev>
In-Reply-To: <21930.rc96262204@nixpkgs.nixlore.dev>
References: <21930@nixpkgs.nixlore.dev> <21930.rc96262204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21930#discussion_r96267145
X-GitHub-Login: Baughn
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

That is to say, I'm deliberately not allowing login with *just* OTP. There aren't enough combinations. It'd take a while, but with the default rate-limit you could guess a valid OTP in a couple of... weeks, I think, at most.
