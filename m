From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.HAP-python: init at 2.7.0
Date: Fri, 10 Apr 2020 19:23:58 +0000
Message-ID: <84895.rc406906015@nixpkgs.nixlore.dev>
In-Reply-To: <84895.patch.bd9df9e83f43@nixpkgs.nixlore.dev>
References: <84895@nixpkgs.nixlore.dev> <84895.patch.bd9df9e83f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84895#discussion_r406906015
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/HAP-python/default.nix b/pkgs/development/python-modules/HAP-python/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    and not test_send_events \
> +    and not test_not_standalone_aid \
> +    and not test_start_stop_async_acc \
> +    and not test_start_stop_sync_acc'
> +  '';
> +
> +  propagatedBuildInputs =
> +    [ curve25519-donna ed25519 cryptography ecdsa zeroconf ];

typical ordering, also, if you have many items in a list, the current best practices should look like propagatedBuildInputs below
```suggestion
  propagatedBuildInputs = [
    curve25519-donna 
    ed25519 
    cryptography 
    ecdsa 
    zeroconf 
  ];
  
  checkInputs = [ pytest ];

  #disable tests needing network
  checkPhase = ''
    pytest -k 'not test_persist \
    and not test_setup_endpoints \
    and not test_auto_add_aid_mac \
    and not test_service_callbacks \
    and not test_send_events \
    and not test_not_standalone_aid \
    and not test_start_stop_async_acc \
    and not test_start_stop_sync_acc'
  '';

```
