From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Fri, 17 Apr 2020 19:18:06 +0000
Message-ID: <83474.c615420532@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#issuecomment-615420532
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man For the client integration you have to manually specify `ACME_DNS_API_BASE` in the `credentialsFile`, yeah. On the server end, you do have to make sure to avoid clashing with other local DNS servers, for what it's worth, which can be tricky since you can't use any port other than 53 for either NS records or `/etc/resolv.conf` nameservers. Here's what I do to use a local `dnscrypt-proxy2` while still serving `acme-dns` on port 53:

```nix
{
  networking.nameservers = [ "::1" ];

  services.dnscrypt-proxy2 = {
    enable = true;
    settings = {
      # We use port 51 to avoid conflicting with patchouli's acme-dns,
      # and forward 53 to it for local connections with iptables rules.
      listen_addresses = [ "[::1]:51" ];
      # ...
    };
  };

  # Forward loopback traffic on port 53 to dnscrypt-proxy2.
  networking.firewall.extraCommands = ''
    ip6tables --table nat --flush OUTPUT
    ${lib.flip (lib.concatMapStringsSep "\n") [ "udp" "tcp" ] (proto: ''
      ip6tables --table nat --append OUTPUT \
        --protocol ${proto} --destination ::1 --destination-port 53 \
        --jump REDIRECT --to-ports 51
    '')}
  '';
}
