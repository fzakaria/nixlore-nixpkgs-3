From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Fri, 17 Feb 2017 21:01:03 +0000
Message-ID: <19703.c280765197@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-280765197
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to use $NEXTCLOUD_CONFIG_DIR and serving Nextcloud from read-only /nix/store, Nextcloud says:

```
Cannot write into "apps" directory
This can usually be fixed by giving the webserver write access to the apps directory or disabling the appstore in the config file.
```

Is it worth it? Right now I'm thinking "no". With rsync there will be some left over files, but Nextcloud lists them in the UI, so they can at least be cleaned up manually.
