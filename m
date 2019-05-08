From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosquitto service default config is insecure
Date: Wed, 08 May 2019 09:48:12 +0000
Message-ID: <27130.c490423004@nixpkgs.nixlore.dev>
In-Reply-To: <27130@nixpkgs.nixlore.dev>
References: <27130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27130#issuecomment-490423004
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just fyi, as of right now the default config is `super` secure as no client is allowed to write or read any topic.
This is due to a change in mosquitto server where an empty ACL file means no access for anyone. I stumbled over this issue after my upgrade to 19.03.

For future generations, this is a setup for a `completely insecure` server:

```nix
{
  services.mosquitto = {
    enable = true;
    host = "0.0.0.0";
    users = {};
    # TODO: secure that shit
    aclExtraConf = ''
      pattern readwrite /#
    '';
    allowAnonymous = true;
  };
}
```
