From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpdas: init at 0.4.4
Date: Wed, 08 Nov 2017 17:38:21 +0000
Message-ID: <31398.c342895351@nixpkgs.nixlore.dev>
In-Reply-To: <31398@nixpkgs.nixlore.dev>
References: <31398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31398#issuecomment-342895351
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program currently looks in $out/etc for configuration. `/etc` might be a better default.

```console
$ mpdas
(17:37:41) [INFO] Cannot parse config file (/nix/store/xcfmrnnqfi50hiaymxixcfvivdfqnlkw-mpdas-0.4.4/etc/mpdasrc).
(17:37:41) [ERROR] AudioScrobbler username or password not set
$ strings $(which mpdas) | grep etc
/nix/store/xcfmrnnqfi50hiaymxixcfvivdfqnlkw-mpdas-0.4.4/etc
```
