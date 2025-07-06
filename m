From: "Aneeqasif" <Aneeqasif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declare Syncthing GUI password option
Date: Sun, 06 Jul 2025 17:53:56 +0000
Message-ID: <85336.c3042302943@nixpkgs.nixlore.dev>
In-Reply-To: <85336@nixpkgs.nixlore.dev>
References: <85336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85336#issuecomment-3042302943
X-GitHub-Login: Aneeqasif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I investigated a bit. The [nixos syncthing module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/syncthing.nix) modifies the syncthing's config at runtime through syncthing's REST API. At the bottom of the [config API page](https://docs.syncthing.net/rest/config.html#rest-config-options-rest-config-ldap-rest-config-gui) I found the following note:
> 
> > The [gui.password](https://docs.syncthing.net/users/config.html#config-option-gui.password) configuration option has special handling to accept already hashed passwords. Any valid bcrypt hash is stored verbatim, while a plaintext password is first hashed.
> 
> This indicates that [@raindev](https://github.com/raindev) is right saying
> 
> > The existing option services.syncthing.extraOptions.gui.password already covers what's being requested in the issue. One of the [secret management schemas](https://nixos.wiki/wiki/Comparison_of_secret_managing_schemes) could be used to deal with the concern of plain text password.
> 
> But the option names changed in the meantime. The following configures user `pkel` with password `test123` without plaintext in the nix store:
> 
> ```
> services.syncthting = {
>     ...
>     settings.gui.user = "pkel";
>     settings.gui.password = "$2a$12$xLQd6Mjts26vEJK9QkG44enLUDAnR0p1UX6IlR1Hu.AEYpCZplUFi";
>     ...
> };
> ```

how to generate this hash from the password? l
