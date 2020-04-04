From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Sat, 04 Apr 2020 22:23:33 +0000
Message-ID: <83896.rc403543688@nixpkgs.nixlore.dev>
In-Reply-To: <83896.patch.4ff523f691c2@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.patch.4ff523f691c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r403543688
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -125,6 +125,73 @@
> [...]
> +       Since this release there's an easy way to customize your PHP install to get a much smaller
> +       base PHP with only wanted extensions enabled. See the following snippet installing a smaller PHP
> +       with the extensions <literal>imagick</literal>, <literal>opcache</literal> and
> +       <literal>pdo_mysql</literal> loaded:
> +
> +       <programlisting>
> +environment.systemPackages = [
> +(pkgs.php.buildEnv { exts = pp: with pp; [

```suggestion
(pkgs.php.buildEnv { extenssions = pp: with pp; [
```
