From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tomcat: allow verbatim config override
Date: Thu, 02 Aug 2018 09:54:35 +0000
Message-ID: <35443.c409872798@nixpkgs.nixlore.dev>
In-Reply-To: <35443@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443#issuecomment-409872798
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Other than that, you can replace tomcat.nix NixOS module with one from nixos-unstable (see https://nixos.org/nixos/manual/#sec-replace-modules for more details).

Thanks, it will help.

> No backporting. It will be available in stable NixOS 18.09, which will be ready in October (2 months left to release)

It's a bit sad, but I understand that the proper release process is better suited for rolling out significant changes. By the way, is there any kid of policy document that describes what should be backported?

> IMO this is stuff from old author, @svanderburg. Ping him if you want some clarifications. Though `webapps` isn't described, I did use it for deploying tomcat webapps.

The type for `virtualHosts` was introduced in this PR, in the following commit: https://github.com/NixOS/nixpkgs/pull/35443/commits/472f16d7fbcd19211f6d0e88a773b4445a49b46e#diff-1ca47ff430c580c1c14cf86b7bd32028R117, apparently authored by @Mic92. So @svanderburg doesn't seem to have anything to do with it.

Now, the thing is, the type specification is indeed wrong. My configuration that works on release-18.03 breaks when I build it with a module from nixos-unstable. First it complains:
```
error: The option `services.tomcat.virtualHosts.[definition 1-entry 1].webapps' defined in `<somefile>.nix' does not exist.
```
If I remove the `webapps` attribute, it complains about `name`:
```
error: The option value `services.tomcat.virtualHosts.[definition 1-entry 1].name' in `<somefile>.nix' is not of type `list of strings'.
```
Finally, if I change `name` into a list of strings, it fails with:
```
error: cannot coerce a list to a string, at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/nixos/modules/services/web-servers/tomcat.nix:218:107
```
I'll prepare a correction. It would be a separate PR, since this one is long merged, right?
