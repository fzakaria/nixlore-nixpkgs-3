From: "tslug" <tslug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn: update-resolve-conf.sh not found
Date: Tue, 29 Dec 2020 00:31:36 +0000
Message-ID: <73822.c751905461@nixpkgs.nixlore.dev>
In-Reply-To: <73822@nixpkgs.nixlore.dev>
References: <73822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73822#issuecomment-751905461
X-GitHub-Login: tslug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> HI
> Thank you for the discussion.
> Finally I used the following expression:
> `environment.etc.openvpn.source = "${pkgs.update-resolv-conf}/libexec/openvpn";`
>
> I will make one last comment once I have gone through the major distributions.
>
> redhat
> debian
> arch
>
> & guix ;-)
>
> Have a good day to you.
> Pierre
>
> cc @abbradar

I had a similar issue, but this fix didn't work for me, even even on today's unstable branch.

I consistently got the same error about not being able to find /etc/openvpn/update-resolv-conf, but worse, it would then alter /etc/resolv.conf to strip my actual DHCP-assigned nameserver out of it, making all my attempts to resolve hostnames fail.

My fix in the end was to remove these two lines from my <vpn_name>.conf file:
`up /etc/openvpn/update-resolv-conf`
`down /etc/openvpn/update-resolv-conf`

And then add this to my configuration.nix:
`services.openvpn.servers.<vpn_name>.updateResolvConf = false;`
