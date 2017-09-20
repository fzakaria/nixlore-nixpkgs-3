From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added quota, changed pop3 default
Date: Wed, 20 Sep 2017 18:33:15 +0000
Message-ID: <29364.c330941473@nixpkgs.nixlore.dev>
In-Reply-To: <29364@nixpkgs.nixlore.dev>
References: <29364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29364#issuecomment-330941473
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's due to `mailUser` and `mailGroup` being null. I think `createMailUser` should default to false, there should be extra conditions in the `optional` when creating the user and group, and there should be assertions:

```nix
      { assertion = cfg.createMailUser -> (cfg.mailUser != null);
        message = "services.dovecot2.createMailUser requires mailUser to be set";
      }
      { assertion = cfg.createMailUser -> (cfg.mailGroup != null);
        message = "services.dovecot2.createMailUser requires mailGroup to be set";
      }
```

Cheers
