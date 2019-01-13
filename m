From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Sun, 13 Jan 2019 08:57:23 +0000
Message-ID: <30459.c453812928@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-453812928
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this is still an issue. A nicer workaround without requiring a separate service to watch wireguard may be:
```nix
networking.wireguard.interfaces.wg0 = {
  preSetup = ''
    # Try to access the DNS for up to 300s
    for i in {1..300}; do
      ${pkgs.iputils}/bin/ping -c1 '<insert domain to resolve here>' && break
      echo "Attempt $i: DNS still not available"
      sleep 1s
    done
  '';
  ...
}
```
On my first try, that succeeded to start the wireguard service after 11 failed attempts (i.e. 11 seconds after network-online).
