From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fail2ban-dashboard: init at 0.6.5, add service module
Date: Tue, 08 Sep 2026 15:12:48 +0000
Message-ID: <429780.rc3959400345@nixpkgs.nixlore.dev>
In-Reply-To: <429780.patch.d1f62d9269d4@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev> <429780.patch.d1f62d9269d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780#discussion_r3959400345
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908151248.QL_okNLdvUpiwGYH28SQaIVEiqP8RJCROl9LOz3RiZI@z>

> diff --git a/nixos/tests/fail2ban-dashboard.nix b/nixos/tests/fail2ban-dashboard.nix
> @@ -0,0 +1,27 @@
> [...]
> +    start_all()
> +
> +    machine.wait_for_unit("fail2ban.service")
> +    machine.wait_for_unit("fail2ban-dashboard.service")
> +
> +    machine.succeed("curl --fail http://localhost:5123")
> +  '';
> +}

```suggestion
{ pkgs, ... }:
{
  name = "fail2ban-dashboard";

  nodes.machine = _: {
    services.fail2ban = {
      enable = true;
      bantime-increment.enable = true;
    };

    services.fail2ban-dashboard = {
      enable = true;
      authPasswordFile = pkgs.writeText "auth-password" "hunter2";
      settings = {
        address = "127.0.0.1:5123";
        auth-user = "admin";
        metrics = true;
        metrics-address = "127.0.0.1:9101";
      };
    };

    environment.systemPackages = [ pkgs.curl ];
  };

  testScript = ''
    start_all()

    machine.wait_for_unit("fail2ban.service")
    machine.wait_for_unit("fail2ban-dashboard.service")

    machine.wait_until_succeeds(
        "journalctl -u fail2ban-dashboard --no-pager | grep -q 'fail2ban version found'"
    )
    machine.fail(
        "journalctl -u fail2ban-dashboard --no-pager | grep -q 'Could not connect to fail2ban socket'"
    )

    machine.fail("curl --fail http://localhost:5123")
    machine.succeed("curl --fail -u admin:hunter2 http://localhost:5123")
    machine.succeed("curl --fail http://localhost:9101/metrics")
  '';
}
```
