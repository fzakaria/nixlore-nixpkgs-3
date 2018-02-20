From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: document password-promptless installation
Date: Tue, 20 Feb 2018 03:09:54 +0000
Message-ID: <35210.rc169208961@nixpkgs.nixlore.dev>
In-Reply-To: <35210.patch.a1647ffc9179@nixpkgs.nixlore.dev>
References: <35210@nixpkgs.nixlore.dev> <35210.patch.a1647ffc9179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35210#discussion_r169208961
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -279,7 +279,8 @@ Retype new UNIX password: ***
> 
>    </listitem>
> 
> -  <listitem><para>If everything went well:
> +  <listitem><para>To prevent the password prompt, set `users.mutableUsers = false;` in `configuration.nix`,
> +              which allows unattended installation necessary in automation. If everything went well:

Maybe:
```xml
<listitem>
  <note>
    <para>
      To prevent the password prompt, set <code>users.mutableUsers = false;</code> in
      <filename>configuration.nix</filename>, which allows unattended installation
      necessary in automation.
    </para>
  </note>
  <para>If everything went well:
```
