From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RFC: Unified PAM settings for different display managers
Date: Sun, 17 Jul 2016 15:40:13 +0000
Message-ID: <17044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17044
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Problem

The current state of PAM configuration in NixOS requires a lot of duplication. Each display manager module contains its own `<name of display manager>` pam service for controlling login, which is a lot of duplication. For example, `pam.services.lightdm` is the same as `pam.services.sddm`.

Because of that, if you want to change the PAM configuration for login, you have to do so depending on which display manager is enabled, which is inconvenient for our users. Setting the rules for _how to login_ should not depend on _which particular display manager_ is used.
###### Ideas for solution

I propose that we try to factor out the common PAM configuration options, and provide a "default" common-auth (name up to debate) pam service or similar that can then be `include`'d by other PAM services, such as graphical or nongraphical display managers. This is also the solution that other distributions, such as Debian, have adopted.
###### Comments?

I have posted this as an issue instead of a PR because I have not put much thought into how to separate the PAM services yet. For example, should we have a `common-auth-autologin` service as well? What are your thoughts for which common PAM services we need? I volunteer to implement this after the details are fleshed out.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17044
