From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-managers: Fix the xsession parameters
Date: Tue, 25 Apr 2017 19:20:37 +0000
Message-ID: <25138.c297137122@nixpkgs.nixlore.dev>
In-Reply-To: <25138@nixpkgs.nixlore.dev>
References: <25138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25138#issuecomment-297137122
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I get:

```
Apr 25 20:56:15 turingmachine xsession[29898]: first: none
Apr 25 20:56:15 turingmachine xsession[29898]: second: +
Apr 25 20:56:15 turingmachine xsession[29898]: third: awesome
Apr 25 20:56:15 turingmachine xsession[29898]: forth:
Apr 25 20:56:15 turingmachine xsession[29898]: fifth:
Apr 25 20:56:15 turingmachine xsession[29898]: first: none
Apr 25 20:56:15 turingmachine xsession[29898]: second:
Apr 25 20:56:15 turingmachine xsession[29898]: third:
Apr 25 20:56:15 turingmachine xsession[29898]: forth:
Apr 25 20:56:15 turingmachine xsession[29898]: fifth:
Apr 25 20:56:15 turingmachine xsession[29898]: 28
```

I added the following:

```diff
  # Handle being called by SDDM.
   if test "''${1:0:1}" = / ; then eval exec $1 $2 ; fi
+ echo "first: $1"
+ echo "second: $2"
+ echo "third: $3"
+ echo "forth: $4"
+ echo "fifth: $5"
```

it is rexeced twice. It may work for you because you are using a desktop manager rather then a window manager.
