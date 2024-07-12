From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup (occ): nextcloud is not installed
Date: Fri, 12 Jul 2024 21:49:56 +0000
Message-ID: <48045.c2226399843@nixpkgs.nixlore.dev>
In-Reply-To: <48045@nixpkgs.nixlore.dev>
References: <48045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48045#issuecomment-2226399843
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this happen to me twice already. The reason is, I believe, that `/var/lib/nextcloud` hadn't been mounted yet when `nextcloud-setup.service` was started.
I hope I solved this by adding
```
systemd.services.nextcloud-setup.serviceConfig = {
  RequiresMountsFor = [ "/var/lib/nextcloud" ];
};
```
to my config. Should we add that to the NixOS module?
