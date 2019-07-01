From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: nginx configuration test fails during nixos-rebuild switch when you have an existing virtualhost and add a new one
Date: Mon, 01 Jul 2019 08:46:28 +0000
Message-ID: <60180.c507174743@nixpkgs.nixlore.dev>
In-Reply-To: <60180@nixpkgs.nixlore.dev>
References: <60180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60180#issuecomment-507174743
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this. Same cause, same symptoms, same easy workaround of manually starting nginx (thankfully). This is the relevant part of the nginx logs, showing that it's starting before ACME gets a chance to create the files it needs:

```
Jul 01 08:34:09 shannon systemd[1]: Starting Nginx Web Server...
Jul 01 08:34:09 shannon c9k38wc85dgg55vmxaw5fcwjzpgmwjgq-unit-script-nginx-pre-start[6661]: nginx: [emerg] BIO_new_file("/var/lib/acme/dev.solson.me/fullchain.pem") failed (SSL: error:02001002:system library:fopen:No such file or directory:fopen('/var/lib/acme/dev.solson.me/fullchain.pem','r') error:2006D080:BIO routines:BIO_new_file:no such file)
Jul 01 08:34:09 shannon c9k38wc85dgg55vmxaw5fcwjzpgmwjgq-unit-script-nginx-pre-start[6661]: nginx: configuration file /nix/store/2xj6haxpdshy0pbwmk14c4ycx2nr08vm-nginx.conf test failed
Jul 01 08:34:09 shannon systemd[1]: nginx.service: Control process exited, code=exited status=1
Jul 01 08:34:09 shannon systemd[1]: nginx.service: Failed with result 'exit-code'.
Jul 01 08:34:09 shannon systemd[1]: Failed to start Nginx Web Server.
```
