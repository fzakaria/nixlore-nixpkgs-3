From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nobody/nogroup shouldn't be used
Date: Wed, 24 Jul 2019 06:47:13 +0000
Message-ID: <55370.c514503350@nixpkgs.nixlore.dev>
In-Reply-To: <55370@nixpkgs.nixlore.dev>
References: <55370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55370#issuecomment-514503350
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also worth mentioning that this list isn't exhaustive as when a group isn't specified in some cases `nogroup` will be used which obviously makes it harder to track them all down.

Correct, something like will help: 

```sh
sudo grep ' 65534 ' --files-with-matches /proc/**/gid_map
```
