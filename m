From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Thu, 26 Mar 2020 18:42:02 +0000
Message-ID: <83438.rc398807676@nixpkgs.nixlore.dev>
In-Reply-To: <83438.patch.301dc05d07fc@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev> <83438.patch.301dc05d07fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#discussion_r398807676
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
> @@ -0,0 +1,34 @@
> [...]
> +    };
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("discourse.service")
> +
> +    machine.sleep(60)

Can it wait for the unicorn port instead? Or use `wait_until_succeeds` below?
