From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 04 Dec 2016 22:53:26 +0000
Message-ID: <20905.rc90788764@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc90788683@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc90788683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90788764
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
> @@ -0,0 +1,211 @@
> [...]
> +          ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} db_sync
> +          # Set up the keystone's PKI infrastructure
> +          ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} pki_setup --keystone-user keystone --keystone-group keystone
> +        '';
> +	postStart = optionalString cfg.bootstrap.enable ''
> +	    # Wait until the keystone is available for use
> +            count=0
> +            while ! curl -s  http://localhost:35357/v2.0 > /dev/null

You need "--fail" option
```
       -f, --fail
              (HTTP)  Fail silently (no output at all) on server errors. This is mostly done to bet‐
              ter enable scripts etc to better deal with failed attempts. In normal  cases  when  an
              HTTP server fails to deliver a document, it returns an HTML document stating so (which
              often also describes why and more). This flag will prevent curl from  outputting  that
              and return error 22.

              This  method  is  not  fail-safe and there are occasions where non-successful response
              codes will slip through, especially when authentication is  involved  (response  codes
              401 and 407).
```
