From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pam: Support Google Authenticator for OTPs
Date: Mon, 16 Jan 2017 16:58:48 +0000
Message-ID: <21930.rc96270508@nixpkgs.nixlore.dev>
In-Reply-To: <21930.rc96262204@nixpkgs.nixlore.dev>
References: <21930@nixpkgs.nixlore.dev> <21930.rc96262204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21930#discussion_r96270508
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

I agree this is strictly an improvement as written. OTP isn't strong enough to be`sufficient` so `required` is good, and the cases I'm worried about will fail-closed due to `pam_deny.so`, so no loss of security there (just missing functionality).

In the 3rd case, I think it's strange to ask for OTP first, then the password; most users will not be accustomed to this and security systems should be familiar to prevent mistakes (e.g. typing password into Google authenticator while on autopilot!). I think it's better to make this 2FA instead of 2SV to mitigate the "figure-out-the-password-without-OTP" vuln, by asking for the password, then always asking for OTP, then accepting/rejecting based on the combination.

Personally, I run SSHD requiring pubkey/cert auth, then GA, so I'll have to tweak this locally, but I wouldn't make that a blocker.

Also, does the global `enableGoogleAuth` option make GA required for console logins? I think by default most users would not want to have 2FA required for local logins, only remote ones.
