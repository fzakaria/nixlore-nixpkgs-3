From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Sat, 21 Dec 2019 02:57:22 +0000
Message-ID: <75389.rc360625087@nixpkgs.nixlore.dev>
In-Reply-To: <75389.rc356409051@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.rc356409051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r360625087
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/slim.nix b/nixos/tests/slim.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +    $machine->waitForFile('${user.home}/.Xauthority');
> +    $machine->succeed('xauth merge ${user.home}/.Xauthority');
> +    $machine->waitForWindow('^IceWM ');
> +
> +    # Make sure SLiM doesn't create a log file
> +    $machine->fail('test -e /var/log/slim.log');
> +  '';

This should just be replacing `make-test.nix` with `make-test-python.nix` above and using:

```python
    start_all()
    machine.wait_for_text("Username:")
    machine.send_chars("${user.name}\n")
    machine.wait_for_text("Password:")
    machine.send_chars("${user.password}\n")

    machine.wait_for_file("${user.home}/.Xauthority")
    machine.succeed("xauth merge ${user.home}/.Xauthority")
    machine.wait_for_window(r"^IceWM ")

    # Make sure SLiM doesn't create a log file
    machine.fail("test -e /var/log/slim.log")
```
