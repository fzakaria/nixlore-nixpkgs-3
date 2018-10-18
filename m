From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Thu, 18 Oct 2018 11:10:03 +0000
Message-ID: <48378.rc226263474@nixpkgs.nixlore.dev>
In-Reply-To: <48378.rc224982783@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.rc224982783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r226263474
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,604 @@
> [...]
> +    return s in ['yes', 'true']
> +
> +# As a fingerprint for determining whether a unit has changed, we use
> +# its absolute path. If it has an override file, we append *its*
> +# absolute path as well.
> +def fingerprint_unit(filename):
> +    fprint = os.path.abspath(filename)
> +    override = '%s.d/overrides.conf' % filename

Yes. python36 is the default python3, and soon it will be python37.
