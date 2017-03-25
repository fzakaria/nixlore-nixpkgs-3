From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ssmtp: use the authPassFile option instead of authPass
Date: Sat, 25 Mar 2017 18:32:52 +0000
Message-ID: <24331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24331
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives users the option of storing the smtp password outside the world-readable Nix store.

This is part of: https://github.com/NixOS/nixpkgs/issues/24288.

I tested this by configuring ssmtp to send mail via my mandrill account:

```nix
{
  networking.defaultMailServer = {
    directDelivery = true;
    root           = "xxx";
    authUser       = "xxx";
    authPassFile   = "xxx"; # I also tested it with: authPass = "xxx";
    hostName       = "smtp.mandrillapp.com";
    useSTARTTLS    = true;
  };
}
```

and then sending some mail.

I also tested it by setting `authPassFile` to a non-existing file or a file with too restrictive permissions. In those cases the correct error message is printed:

> sendmail: Could not open the AuthPassFile xxx

Setting `authPassFile` to an empty file correctly produces the following error message:

> sendmail: Error while reading a line from the AuthPassFile xxx, or it is empty

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24331
base-commit: 13007957e5bf8bf31f7c99a054e2f0bdb395e860
