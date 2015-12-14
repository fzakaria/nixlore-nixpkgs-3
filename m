From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] acme service: letsencrypt cert auto-renewal with simp_le
Date: Mon, 14 Dec 2015 07:55:14 +0000
Message-ID: <11506.c164371664@nixpkgs.nixlore.dev>
In-Reply-To: <11506@nixpkgs.nixlore.dev>
References: <11506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11506#issuecomment-164371664
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from being on unstable, what's needed in order to use this now? A simple config lands me with

``` text
error: The option `security.acme' defined in `/etc/nixos/service/acme.nix' does not exist.
(use ‘--show-trace’ to show detailed location information)
```

Config:

``` nix
  security.acme =
  {
    certs =
    {
      "pastespace.org" =
      {
        webroot = "/home/http/acme.pastespace.org";
        extraDomains =
        {
          "www.pastespace.org" = null;
          "mail.pastespace.org" = null;
        };
        email = "contact@jeaye.com";
        user = "acme";
        group = "acme";
        postRun = "systemctl reload httpd.service";
      };
    };
  };
```

EDIT: Answered by clever in IRC: unstable is a few days behind as things get tested. Cheers.
