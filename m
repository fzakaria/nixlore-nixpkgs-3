From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: properly fix permissions issue by in postStart
Date: Mon, 31 Mar 2014 10:28:19 +0000
Message-ID: <2081.c39073928@nixpkgs.nixlore.dev>
In-Reply-To: <2081@nixpkgs.nixlore.dev>
References: <2081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2081#issuecomment-39073928
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i guess someone anticipated people would play with `PermissionsStartOnly` by writing

``` sh
                else
                  # For non-root operation.
                  initdb
                fi
```

but i think it's redundant
