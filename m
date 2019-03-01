From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Fri, 01 Mar 2019 19:50:30 +0000
Message-ID: <56323.rc261736481@nixpkgs.nixlore.dev>
In-Reply-To: <56323.rc260928475@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.rc260928475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r261736481
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -1,72 +1,27 @@
> [...]
> -    dontStrip = true;
> -    dontPatchELF = true;
> -    dontPatchShebangs = false;
> -
> -    propagatedBuildInputs = with py.pkgs; [
> -      pycrypto paramiko jinja2 pyyaml httplib2 boto six netaddr dnspython jmespath dopy
> -    ] ++ stdenv.lib.optional windowsSupport pywinrm;
> +  ansible_2_5 = python3Packages.ansible.overridePythonAttrs(old: rec {

Fixed
