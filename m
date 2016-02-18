From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make local udev rules higher prioritized
Date: Thu, 18 Feb 2016 18:13:40 +0000
Message-ID: <13059.c185842129@nixpkgs.nixlore.dev>
In-Reply-To: <13059@nixpkgs.nixlore.dev>
References: <13059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13059#issuecomment-185842129
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will actually make some rules _lower_ priority, such as:

```
    # Name network interfaces after their MAC address.
    services.udev.extraRules =
      ''
        SUBSYSTEM!="net", GOTO="my_end"
        IMPORT{builtin}="net_id"
        KERNEL=="vnet*", GOTO="my_end"
        NAME=="", ENV{ID_NET_NAME_MAC}!="", NAME="$env{ID_NET_NAME_MAC}"
        LABEL="my_end"
      '';
```

Because of the `NAME==""` guard, it won't execute since systemd's `80-net-setup-link.rules` has

```
NAME=="", ENV{ID_NET_NAME}!="", NAME="$env{ID_NET_NAME}"
```
