From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: init at 0.8.3
Date: Tue, 01 Dec 2020 07:57:06 +0000
Message-ID: <84939.rc533135094@nixpkgs.nixlore.dev>
In-Reply-To: <84939.patch.5d7ef923cb10@nixpkgs.nixlore.dev>
References: <84939@nixpkgs.nixlore.dev> <84939.patch.5d7ef923cb10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84939#discussion_r533135094
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6452,6 +6452,10 @@ in {
>  
>    salmon-mail = callPackage ../development/python-modules/salmon-mail { };
>  
> +  sane = disabledIf (!isPy3k) (callPackage ../development/python-modules/sane {

Looks like it is still more common to disable packages for Python 2 in the expressions themselves:

```ShellSession
$ rg 'disabledIf' pkgs/top-level/python-packages.nix | wc -l
34
$ rg -l 'disabled =' pkgs/development/python-modules/ | wc -l
1016
```
