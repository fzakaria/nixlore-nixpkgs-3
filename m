From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Old PostgreSQL installations no longer work
Date: Wed, 02 Apr 2014 18:43:35 +0000
Message-ID: <2097.c39367836@nixpkgs.nixlore.dev>
In-Reply-To: <2097@nixpkgs.nixlore.dev>
References: <2097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2097#issuecomment-39367836
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably we can do something like this in the preStart script:

```
if ! [ -e ${dataDir}/postgresql-user-created ]; then
  createuser postgresql --superuser ...
  touch ${dataDir}/postgresql-user-created
fi
```

to repair old installations.
