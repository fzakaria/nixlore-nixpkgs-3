From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What does it mean?
Date: Sat, 24 Jun 2017 00:45:45 +0000
Message-ID: <26800.c310802226@nixpkgs.nixlore.dev>
In-Reply-To: <26800@nixpkgs.nixlore.dev>
References: <26800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26800#issuecomment-310802226
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`*` and `<name>` have special meaning in option names:

- `interface.<name>`: The option `interface` has type attributes of submodules, `<name>` being the attribute name.
- `peers.*`: The option `peers` has type list of submodules, `*` being the index in the list.

There is an example for the `networking.wireguard` option that show how it can be used:
```nix
  networking.wireguard = {
    wg0 = {
      ips = [ "192.168.20.4/24" ];
      privateKey = "yAnz5TF+lXXJte14tji3zlMNq+hd2rYUIgJBgB3fBmk=";
      peers = [
        { allowedIPs = [ "192.168.20.1/32" ];
          publicKey  = "xTIBA5rboUvnH4htodjb6e697QjLERt1NAB4mZqp8Dg=";
          endpoint   = "demo.wireguard.io:12913"; }
       ];
    };
  };
```
