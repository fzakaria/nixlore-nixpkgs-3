From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Thu, 03 Mar 2016 02:12:05 +0000
Message-ID: <12847.c191542643@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-191542643
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps, the dirs that actually got added to `XDG_DATA_DIRS` are:

```
$ find /nix/store/k4asxzcl0xw5148g97217gvdn0kqfvp3-evolution-ews-3.18.4/ -type d | grep -v /locale | cut -d / -f 5-100

lib
lib/evolution
lib/evolution/modules
lib/evolution-data-server
lib/evolution-data-server/addressbook-backends
lib/evolution-data-server/registry-modules
lib/evolution-data-server/calendar-backends
lib/evolution-data-server/camel-providers
share
share/evolution
share/evolution/errors
share/evolution-data-server
share/evolution-data-server/ews
share/appdata
```
