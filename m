From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ansible: Fix connection plugins and add support for NETCONF
Date: Thu, 31 Oct 2019 15:19:56 +0000
Message-ID: <72370.rc341200548@nixpkgs.nixlore.dev>
In-Reply-To: <72370.rc341194596@nixpkgs.nixlore.dev>
References: <72370@nixpkgs.nixlore.dev> <72370.rc341194596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72370#discussion_r341200548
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

This would remove the guarantee that `ansible_connection` gets executed with the same Python version, wouldn't it?

It was like this before until https://github.com/ansible/ansible/commit/0feea669880e4387e7d243812fb8ba9e9d1bbb16 which was necessary to fix https://github.com/ansible/ansible/issues/35902, so I think they'd be reluctant to accept that change.

Edit: But sure, that's fine for us downstream.
