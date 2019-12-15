From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Port NixOs tests to python
Date: Sun, 15 Dec 2019 15:40:19 +0000
Message-ID: <75695.rc357986922@nixpkgs.nixlore.dev>
In-Reply-To: <75695.r332271442@nixpkgs.nixlore.dev>
References: <75695@nixpkgs.nixlore.dev> <75695.r332271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75695#discussion_r357986922
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/limesurvey.nix b/nixos/tests/limesurvey.nix
> @@ -13,9 +13,11 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
> +    start_all()
>  
> -    $machine->waitForUnit('phpfpm-limesurvey.service');
> -    $machine->succeed('curl http://example.local/') =~ /The following surveys are available/ or die;
> +    machine.wait_for_unit("phpfpm-limesurvey.service")
> +    machine.succeed(
> +        'curl http://example.local/ | grep -q "The following surveys are available"'
> +    )

how about:

```python
assert "The following surveys are available" in machine.succeed("curl http://example.local/")
```
