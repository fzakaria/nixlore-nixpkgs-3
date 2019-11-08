From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ansible: Fix connection plugins and add support for NETCONF
Date: Fri, 08 Nov 2019 22:06:43 +0000
Message-ID: <72370.rc344385489@nixpkgs.nixlore.dev>
In-Reply-To: <72370.rc341194596@nixpkgs.nixlore.dev>
References: <72370@nixpkgs.nixlore.dev> <72370.rc341194596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72370#discussion_r344385489
X-GitHub-Login: mweinelt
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

Is this still an issue for you?
