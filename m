From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS sshd_config and/or PAM(?) breaks this config
Date: Fri, 07 Aug 2020 20:28:33 +0000
Message-ID: <18503.c670699968@nixpkgs.nixlore.dev>
In-Reply-To: <18503@nixpkgs.nixlore.dev>
References: <18503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18503#issuecomment-670699968
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason for this might be here in the openssh module:

```
    security.pam.services.sshd =
      { startSession = true;
        showMotd = true;
        unixAuth = cfg.passwordAuthentication;
      };
```

I don't know how `usePAM` and `PasswordAuthentication` interact, but it definitely breaks my usual configuration of:

```
UsePAM yes
PasswordAuthentication no
ChallengeResponseAuthentication yes
```

In this case, I am not prompted for my password through PAM as expected, since the PAM module has had unix auth disabled.
