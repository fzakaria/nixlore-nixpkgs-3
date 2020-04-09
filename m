From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Thu, 09 Apr 2020 15:49:32 +0000
Message-ID: <84783.c611602434@nixpkgs.nixlore.dev>
In-Reply-To: <84783@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#issuecomment-611602434
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense to separate server and agent to corresponding modules (and probably systemd units).
```
{
  services.k3s = {
    agent = {
      enable = true;
      docker = true;
      serverAddr = "https://10.0.0.10:6443";
      token = "sometoken";
    };
    server = {
      enable = true;
    };
  };
}
```
