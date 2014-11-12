From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: root and user got locked
Date: Wed, 12 Nov 2014 23:26:58 +0000
Message-ID: <4955.c62814720@nixpkgs.nixlore.dev>
In-Reply-To: <4955@nixpkgs.nixlore.dev>
References: <4955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4955#issuecomment-62814720
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting from `configuration.nix(5)` the description for `users.extraUsers.<name?>.hashedPassword`:

> Specifies the (hashed) password for the user. The options hashedPassword, password and passwordFile controls what password is set for the user. hashedPassword overrides both password and passwordFile. password overrides passwordFile. If none of these three options are set, no password is assigned to the user, and the user will not be able to do password logins. If the option users.mutableUsers is true, the password defined in one of the three options will only be set when the user is created for the first time. After that, you are free to change the password with the ordinary user management commands. If users.mutableUsers is false, you cannot change user passwords, they will always be set according to the password options.
>
> Default: null
>
> Declared by: &lt;nixpkgs/nixos/modules/config/users-groups.nix>

You must configure your users passwords! See also `security.initialRootPassword`.
