From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Tue, 23 Jun 2020 14:37:03 +0000
Message-ID: <65231.rc444274768@nixpkgs.nixlore.dev>
In-Reply-To: <65231.patch.33c4a4bdd52a@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev> <65231.patch.33c4a4bdd52a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#discussion_r444274768
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/grub.nix b/nixos/tests/grub.nix
> @@ -0,0 +1,52 @@
> [...]
> +    machine.send_monitor_command("sendkey ret")
> +
> +    with subtest("Valid credentials are accepted"):
> +        machine.wait_for_console_text("Enter username:")
> +        machine.send_chars("alice\n")
> +        machine.wait_for_console_text("Enter password:")
> +        machine.send_chars("supersecret\n\n")
> +        machine.wait_for_console_text("Linux version")

wrapping these repeating lines into a function so that you can say

```python
select_all_configurations()
with subtest("Invalid credentials are rejected"):
        grub_login_as("wronguser", "wrongsecret")

select_all_configurations()
with subtest("Valid credentials are accepted"):
    grub_login_as("alice", "supersecret")
```

would make this test a nice example of how declarative integration test can be looking.
