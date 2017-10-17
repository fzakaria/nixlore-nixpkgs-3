From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postfix: $variables inconsistently available in config values
Date: Tue, 17 Oct 2017 19:08:56 +0000
Message-ID: <30521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30521
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If I use a Postfix `$variable` in a configuration value that takes a string (for example, `services.postfix.origin = "$mydomain";`), it is passed through to Postfix verbatim.

If I use one in a configuration value that takes a list (for example, `services.postfix.destination = [ "mail" "mail.$mydomain" ];`), the dollar sign is escaped, so `postconf -n` shows `mydestination = mail mail.$$mydomain`.

The problem code is in [postfix.nix](/NixOS/nixpkgs/blob/release-17.09/nixos/modules/services/mail/postfix.nix#L29), where `mkList` calls `escape` but `mkVal` does not in the terminal else clause.

I *think* the preferred solution would be to remove `escape` from `mkList` as well, so that we can use `$variables` consistently in Postfix configuration (most Postfix documentation and internet help in general assumes these are available); if the original author of this module had a reason for wanting to always dollar-escape configuration values, then I guess extraConfig is an acceptable way to use `$variables` if we really want them, but it does add some warnings when you redefine things like mydestination.

## Technical details

* System: NixOS 17.09.1716.68ef4b14bc (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1716.68ef4b14bc
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30521
