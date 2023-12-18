From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Mon, 18 Dec 2023 07:21:24 +0000
Message-ID: <31611.c1859680478@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-1859680478
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/255547 has been merged, now we can use following config as workaround.

```nix
  security.sudo.extraConfig = ''
    # Keep SSH_AUTH_SOCK so that pam_ssh_agent_auth.so can do its magic.
    Defaults env_keep+=SSH_AUTH_SOCK
  '';
  security.pam.services =
    let
      serviceCfg = service: {
        rules.auth.ssh-agent-custom = {
          control = "sufficient";
          # order = config.security.pam.services.${service}.rules.auth.u2f.order + 10;
          modulePath = "${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so";
          settings.file = "/etc/ssh/authorized_keys.d/%u";
        };
      };
    in
    lib.flip lib.genAttrs serviceCfg [ "sudo" "i3lock" ];
```
