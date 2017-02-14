From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 22:39:24 +0000
Message-ID: <16654.c279859425@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-279859425
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I kept it for two reasons:

- The legacy API, and
- It seems in other _attrset_ interfaces elsewhere (I cannot think of a concrete example at the moment) that there is an attribute that can be given on the set to override the name inferred from the top-level key of the set; so it seemed idiomatic to me

I'm inclined to keep it because it seems like it is being used elsewhere in the codebase, e.g:

```
# nixpkgs/nixos/modules/misc/locate.nix
    security.wrappers = mkIf isMLocate {
      mlocate = {
        group = "mlocate";
        owner = "root";
        permissions = "u+rx,g+x,o+x";
        setgid = true;
        setuid = false;
        program = "locate";
      };
    };
```
