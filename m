From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 02:03:16 +0000
Message-ID: <19529.rc90370688@nixpkgs.nixlore.dev>
In-Reply-To: <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.patch.ac110a1b6a34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90370688
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
> @@ -0,0 +1,369 @@
> [...]
> +	export OS_AUTH_URL=http://localhost:5000/v2.0
> +	export OS_USERNAME=${cfg.keystoneAdminUsername}
> +	export OS_PASSWORD=${cfg.keystoneAdminPassword}
> +	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
> +
> +        # Wait until the keystone is available for use
> +        count=0
> +        while ! keystone user-get ${cfg.keystoneAdminUsername} > /dev/null

Here you could do a nice trick. Becasue keystone can hang for whatever reason, you could prefix it with timeout i.e: "timeout 30 keystone...."

Next thing (just to consider) is to use $SECONDS variable instead of count, so you know for how long you will be trying. ($SECONDS gives you seconds since bash started, so you could check condition like :
```
max=$(($SECONDS+30))
if [ $SECONDS < $max ];then
  break
fi
```
)
