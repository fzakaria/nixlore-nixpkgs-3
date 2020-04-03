From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: support overridable virtual hosts
Date: Fri, 03 Apr 2020 23:38:04 +0000
Message-ID: <73113.c608825708@nixpkgs.nixlore.dev>
In-Reply-To: <73113@nixpkgs.nixlore.dev>
References: <73113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73113#issuecomment-608825708
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse
I’m a little surprised by the invasive enforced
```
        <Directory "${documentRoot}">
            Options Indexes FollowSymLinks
            AllowOverride None
            ${allGranted}
        </Directory> 
```
part of a vhost, is there no more way to define a "private" vhost? (like one where we want authenticated users only)

EDIT: seems like it’s not recent (I just never noticed it before) and it can be overriden by a subsequent Directory directive, so I guess it’s nothing new there..
