From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imapfilter is broken
Date: Sun, 23 Feb 2020 22:53:03 +0000
Message-ID: <78304.c590126227@nixpkgs.nixlore.dev>
In-Reply-To: <78304@nixpkgs.nixlore.dev>
References: <78304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78304#issuecomment-590126227
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to get it working with this either though:

```shell
$ SSLCAFILE=/nix/store/ix06bh151ysvw2rrggk158bqji67zh6s-etc/etc/ssl/certs/ca-bundle.crt imapfilter -v -e 'a = IMAP { server = "imap.yourserver.com", username = "yourusername", password = "yourpassword", ssl = "auto" }'
imapfilter: initiating SSL connection to imap.yourserver.com; error:1416F086:SSL routines:tls_process_server_certificate:certificate verify failed
imapfilter: login request to yourusername@imap.yourserver.com failed
```

```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.3.2, channels(cody): "home-manager, nixos-unstable-20.03pre210300.05626cc86b8", channels(root): "nixos-20.03pre210300.05626cc86b8, nixos-unstable-20.03pre210300.05626cc86b8", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```
