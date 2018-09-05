From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam's "Steam Play" feature does not work on NixOS
Date: Wed, 05 Sep 2018 22:34:21 +0000
Message-ID: <45492.c418903252@nixpkgs.nixlore.dev>
In-Reply-To: <45492@nixpkgs.nixlore.dev>
References: <45492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45492#issuecomment-418903252
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the ulimit issue, this works for me:
```
# Set limits for esync.
systemd.extraConfig = "DefaultLimitNOFILE=1048576";

security.pam.loginLimits = [{
    domain = "*";
    type = "hard";
    item = "nofile";
    value = "1048576";
}];
```
