From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: make all plugins optional
Date: Mon, 06 Apr 2020 06:06:10 +0000
Message-ID: <84433.rc403847747@nixpkgs.nixlore.dev>
In-Reply-To: <84433.patch.095beda2839a@nixpkgs.nixlore.dev>
References: <84433@nixpkgs.nixlore.dev> <84433.patch.095beda2839a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84433#discussion_r403847747
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -337,6 +330,71 @@ in {
> [...]
> +        default = false;
> +        description = ''
> +          Enable the FortiSSL plugin.
> +          </para><para>
> +          If you enable this option the
> +          <literal>networkmanager_fortisslvpn</literal> plugin will be added to
> +          the <option>networking.networkmanager.packages</option> option
> +          so you don't need to to that yourself.

Maybe something like:
```suggestion
          If you enable this option, the
          <literal>networkmanager_fortisslvpn</literal> plugin will be added to
          <option>networking.networkmanager.packages</option> for you.
```
(mimic however you decide to reorganize this in all the other options as well)
