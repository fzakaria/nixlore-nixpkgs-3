From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_4: init at 2.4.0.0
Date: Sat, 07 Oct 2017 00:56:07 +0000
Message-ID: <30073.rc143317941@nixpkgs.nixlore.dev>
In-Reply-To: <30073.patch.189a6204eabf@nixpkgs.nixlore.dev>
References: <30073@nixpkgs.nixlore.dev> <30073.patch.189a6204eabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30073#discussion_r143317941
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/2.4.nix b/pkgs/tools/admin/ansible/2.4.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = with pythonPackages; [
> +    pycrypto paramiko jinja2 pyyaml httplib2 boto six netaddr dns
> +  ] ++ stdenv.lib.optional windowsSupport pywinrm;
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://www.ansible.com;
> +    description = "A simple automation tool";
> +    license = with licenses; [ gpl3] ;

style nit: This should have a space before the `]`
