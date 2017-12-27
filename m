From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No HTTPS after enabling ACME for nginx virtualHosts in 17.09
Date: Wed, 27 Dec 2017 22:48:57 +0000
Message-ID: <33116.c354190098@nixpkgs.nixlore.dev>
In-Reply-To: <33116@nixpkgs.nixlore.dev>
References: <33116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33116#issuecomment-354190098
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realized I hadn't done `nixos-rebuild switch --upgrade` or that there were newer commits on `17.09`.

No longer getting the above error, but not getting HTTPS. 

```
$ curl -i https://127.0.0.1
curl: (7) Failed to connect to 127.0.0.1 port 443: Connection refused
```

(I checked and I have `networking.firewall.allowedTCPPorts = [ 80 443 8000 8080 ];`.)
