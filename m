From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud doesn't create the needed groups
Date: Wed, 07 Nov 2018 07:21:03 +0000
Message-ID: <48881.c436528354@nixpkgs.nixlore.dev>
In-Reply-To: <48881@nixpkgs.nixlore.dev>
References: <48881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48881#issuecomment-436528354
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've enabled nginx and deployed nextcloud on one of my machine. A quick run in journalctl shows no error (and nextcloud yet I can't access the webUI. Is there anything required to enable the webui ?
```
           └─phpfpm.slice
             └─phpfpm-nextcloud.service
               ├─683 php-fpm: master process (/nix/store/1645dgx0032hqsf0m923miz55nsd86fv-phpfpm-nextcloud.conf)
               ├─690 php-fpm: pool nextcloud
               └─691 php-fpm: pool nextcloud

```
I've used a fake domainName "toto.com" since my server has no domain. Could that be it ? should I address it by its IP instead ?
