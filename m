From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Add config options to configure allowed commands in sudoers
Date: Mon, 16 Oct 2017 00:36:56 +0000
Message-ID: <30456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30456
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Feature description

Currently `security.sudo` doesn't provide very detailed configuration options.

Currently you have to set up most things with `security.sudo.extraConfig`. It would be nice if NixOS made configuring this easier and more granular.

A common use case is to allow some users or groups to run specific commands as root.

For example, to allow my `consul` user to run a [script check](https://www.consul.io/docs/agent/checks.html) to determine whether some service is up, it has to be able to run a specific command as root.

Configuring this in NixOS will also make it easier for the user to not trip over the escaping rules of the sudoers entry (though, awesomely, something in nixpkgs already checks for correct syntax!).

Here's a snippet I wrote that we might use to implement this:

```nix
{
    # From `man 5 sudoers`:
    #   Note that the following characters must be escaped with a ‘\’ if
    #   they are used in command arguments: ‘,’, ‘:’, ‘=’, ‘\’.
    security.sudo.extraConfig = ''
      consul ALL=(root) NOPASSWD: ${builtins.replaceStrings [ "," ":" "=" "\\" ] [ "\\," "\\:" "\\=" "\\\\" ] theCommand}
    '';
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30456
