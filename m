From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos module: add running tasks in service tests
Date: Mon, 24 Oct 2016 18:14:17 +0000
Message-ID: <19825.rc84748928@nixpkgs.nixlore.dev>
In-Reply-To: <19825.patch.b4cb9c381381@nixpkgs.nixlore.dev>
References: <19825@nixpkgs.nixlore.dev> <19825.patch.b4cb9c381381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19825#discussion_r84748928
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mesos.nix b/nixos/tests/mesos.nix
> @@ -1,32 +1,78 @@
> [...]
> +      $master->waitForUnit("mesos-master.service");
> +      $slave->waitForUnit("mesos-slave.service");
> +
> +      $master->waitForOpenPort(5050);
> +      $slave->waitForOpenPort(5051);
> +
> +      # is slave registred? 
> +      $master->waitUntilSucceeds("curl --fail http://master:5050/master/slaves".

if you're trying to reduce output clutter, you might also want to use `curl -s` and `grep -q` here
