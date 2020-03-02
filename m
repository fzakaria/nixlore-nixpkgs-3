From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.bacpypes: init at 0.18.0
Date: Mon, 02 Mar 2020 17:07:24 +0000
Message-ID: <76191.rc386526292@nixpkgs.nixlore.dev>
In-Reply-To: <76191.patch.baeff618620e@nixpkgs.nixlore.dev>
References: <76191@nixpkgs.nixlore.dev> <76191.patch.baeff618620e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76191#discussion_r386526292
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bacpypes/default.nix b/pkgs/development/python-modules/bacpypes/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  dontUseSetuptoolsCheck = true;
> +  disabledTests = [
> +    # Test fails with a an error: AssertionError: assert 30 == 31
> +    "test_recurring_task_5"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/JoelBender/bacpypes;

```suggestion
    homepage = "https://github.com/JoelBender/bacpypes";
```
