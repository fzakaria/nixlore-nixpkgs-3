From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 10 Apr 2019 16:16:22 +0000
Message-ID: <58464.c481758861@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#issuecomment-481758861
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that you can just directly `curl` the digitalocean metadata API for public keys and userdata. No need for bringing in `cloud-init` and `openstack`

https://developers.digitalocean.com/documentation/metadata/

You could put this in a systemd unit that starts up at boot:
```
curl http://169.254.169.254/metadata/v1/public-keys > /root/.ssh/authorised_keys
```

and:
```
curl http://169.254.169.254/metadata/v1/user-data > /etc/nixos/configuration.nix
nixos-rebuild switch
```


This is similar to what the NixOS amazon, GCE and Azure images do
