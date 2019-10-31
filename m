From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ansible: Fix connection plugins and add support for NETCONF
Date: Thu, 31 Oct 2019 15:09:42 +0000
Message-ID: <72370.rc341194596@nixpkgs.nixlore.dev>
In-Reply-To: <72370.patch.d61c571a2f28@nixpkgs.nixlore.dev>
References: <72370@nixpkgs.nixlore.dev> <72370.patch.d61c571a2f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72370#discussion_r341194596
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
> @@ -29,6 +30,10 @@ buildPythonPackage rec {
>  
>    prePatch = ''
>      sed -i "s,/usr/,$out," lib/ansible/constants.py
> +
> +    # Use the unwrapped version of ansible-connection as ansible executes
> +    # it directly through the python interpreter.
> +    sed -i "s,ansible-connection,.ansible-connection-wrapped," lib/ansible/executor/task_executor.py

Removing `python` from
```
[python, ansible_connection, to_text(os.getppid())]
```
is likely more robust. It would also be worth upstreaming that change IMO.
