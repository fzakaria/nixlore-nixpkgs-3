From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Mon, 31 Jul 2017 08:48:05 +0000
Message-ID: <27105.c319006675@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-319006675
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra it makes possible to concatenate all mappings to 127.0.0.1 into one line:
```
127.0.0.1 foo.bar localhost
```
Via `extraHosts` it can only be done like this:
```
127.0.0.1 localhost
127.0.0.1 foo.bar
```
which sometimes leads to problems as /etc/hosts actually works as two-way mapping. This PR ensures that every IP occurs only once, and 127.0.0.1 is treated specially only in a way that it guarantees that it will map to `localhost`.

Regarding `networking.fqdn`: according to, for example, [this](https://serverfault.com/questions/331936/setting-the-hostname-fqdn-or-short-name), first column of /etc/hosts should always contain FQDN of the server. `networking.fqdn` emits its contents in first column of 127.0.0.1. Since in "vanilla" linux it is done manually and such FQDN can differ from `hostname ++ domain name`, I added it as a separate option to support such use cases (however I do not know if those actually exist).
