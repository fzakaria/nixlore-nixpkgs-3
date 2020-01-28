From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/auto: remove
Date: Tue, 28 Jan 2020 14:22:50 +0000
Message-ID: <78583.rc371830760@nixpkgs.nixlore.dev>
In-Reply-To: <78583.patch.c95612a5a2d4@nixpkgs.nixlore.dev>
References: <78583@nixpkgs.nixlore.dev> <78583.patch.c95612a5a2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78583#discussion_r371830760
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -445,6 +445,39 @@ users.users.me =
> [...]
> +     The <option>services.xserver.displayManager.auto</option> module has been removed.
> +     It was only intended for use in internal NixOS tests, and gave the false impression
> +     of it being a special display manager when it's actually LightDM.
> +     Please use the <xref linkend="opt-services.xserver.displayManager.lightdm.autoLogin"/> options instead,
> +     or any other display manager in NixOS as they all support auto-login. If you used this module specifically
> +     because it permitted root auto-login you can override the lightdm-autologin pam module like:
> +<programlisting>
> +<link xlink:href="opt-security.pam.services._name__.text">security.pam.services.lightdm-autologin.text</link> = lib.mkForce ''

```suggestion
<link xlink:href="#opt-security.pam.services._name__.text">security.pam.services.lightdm-autologin.text</link> = lib.mkForce ''
```
