From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: add listen option
Date: Thu, 13 Jul 2017 09:37:59 +0000
Message-ID: <27287.c315027059@nixpkgs.nixlore.dev>
In-Reply-To: <27287@nixpkgs.nixlore.dev>
References: <27287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27287#issuecomment-315027059
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of `forceSSL` the address and port have to be different variables. Something like this maybe could do it:
```
services.nginx.virtualHosts.<name>.listen = [ 
  { address = "192.xxx.xxx.xxx"; port = 80; }
  { address = "192.xxx.xxx.xxx"; port = 443; }
];
```
