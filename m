From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNSCrypt project is closed.
Date: Mon, 05 Feb 2018 14:42:41 +0000
Message-ID: <33540.c363104193@nixpkgs.nixlore.dev>
In-Reply-To: <33540@nixpkgs.nixlore.dev>
References: <33540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33540#issuecomment-363104193
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To finish my advertisement, on nixpkgs master you can do e.g.:
```
  services.kresd = {
    enable = true;
    extraConfig = ''
      policy.add(policy.all(policy.TLS_FORWARD({
        { '2620:fe::fe', hostname = 'dns.quad9.net', ca_file = '/etc/ssl/certs/ca-bundle.crt' },
      })))
    '';
  };
```

More possibilities in [docs](https://knot-resolver.readthedocs.io/en/stable/modules.html#forwarding-over-tls-protocol-dns-over-tls) (e.g. certificate pinning).  Feel free to reach out to me/us: [gitter](https://gitter.im/CZ-NIC/knot-resolver), [ML](https://lists.nic.cz/cgi-bin/mailman/listinfo/knot-resolver-users), [GitLab](https://gitlab.labs.nic.cz/knot/knot-resolver/issues), ...
