From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Tue, 10 Jan 2017 21:48:46 +0000
Message-ID: <21416.rc95465276@nixpkgs.nixlore.dev>
In-Reply-To: <21416.rc94307925@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev> <21416.rc94307925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#discussion_r95465276
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mesos.nix b/nixos/tests/mesos.nix
> @@ -1,32 +1,91 @@
> [...]
> +      virtualisation.docker.enable = true;
> +      services.mesos = {
> +        slave = {
> +          enable = true;
> +          master = "master:5050";
> +          dockerRegistry = registry;
> +          executorEnvironmentVariables = {
> +            PATH = "/run/current-system/sw/bin";

@kamilchm In the test framework in `mesos_test.py` we set the command to `cat test.result`, but that'll only work if `cat` is accessible on `$PATH` (in the original source (which remains unchanged, btw), the default mesos agent path is the typical /bin:/usr/bin:...etc..., so on normal distros `cat` and such would be on `$PATH`). So, to keep our test simple (that is, to avoid patching in the full path to `cat` in `mesos_test.py`) we mimic how mesos would run on other distros by using `/run/current-system/sw/bin` in this test case.

Alternatively, we could set the default to `/run/current-system/sw/bin` (e.g. via the `executorEnvironmentVariables.PATH`) so stuff like `coreutils` are accessible by default, and then we could remove this line.

Thoughts?
