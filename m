From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipykernel: fix permissions when installing kernels
Date: Wed, 12 Dec 2018 11:13:49 +0000
Message-ID: <51906.rc240973013@nixpkgs.nixlore.dev>
In-Reply-To: <51906@nixpkgs.nixlore.dev>
References: <51906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51906#discussion_r240973013
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/ipykernel_writable_temp.patch b/pkgs/development/python-modules/ipykernel/ipykernel_writable_temp.patch
> @@ -0,0 +1,21 @@
> [...]
> + 
> + from jupyter_client.kernelspec import KernelSpecManager
> +@@ -72,6 +73,8 @@ def write_kernel_spec(path=None, overrides=None, extra_arguments=None):
> +     
> +     # stage resources
> +     shutil.copytree(RESOURCES, path)
> ++    perms = stat.S_IMODE(os.lstat(path).st_mode)
> ++    os.chmod(path, perms | stat.S_IWRITE)

Upstream might also accept this patch.
