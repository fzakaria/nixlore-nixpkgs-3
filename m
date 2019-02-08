From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.azure-keyvault: init at 1.1.0
Date: Fri, 08 Feb 2019 03:01:56 +0000
Message-ID: <54976.rc254943723@nixpkgs.nixlore.dev>
In-Reply-To: <54976.rc253047580@nixpkgs.nixlore.dev>
References: <54976@nixpkgs.nixlore.dev> <54976.rc253047580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54976#discussion_r254943723
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msrestazure/default.nix b/pkgs/development/python-modules/msrestazure/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [ adal msrest ];
> +
> +  # TypeError: async_poller() missing 4 required positional arguments: 'client',
> +  # 'initial_response', 'deserialization_callback', and 'polling_method'
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "MS wrapper around wrapper around requests without description";

yes they are a dependency of one lib i need :(
