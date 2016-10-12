From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker deamon not restarted after upgrade
Date: Wed, 12 Oct 2016 09:53:21 +0000
Message-ID: <19478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19478
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I ran an a deployment that updated `docker` from `1.10.3` to `1.12.1`. After the deployment I noticed that I was running into an error:

```
10:43:09 Error response from daemon: client is newer than server (client API version: 1.24, server API version: 1.22)
```

It turned out that the old docker deamon version was still running. After running `systemctl restart docker` the correct docker deamon version was running. Oddly enough I also had to do `systemctl restart docker.socket` because the socket was missing.
### Steps to reproduce

Not sure how to reproduce this.. i updated an existing nixops controlled server to 16.09 and the above happened.
## Technical details
- System: 16.09pre-git (Flounder)
- Nix version: 1.11.4
- Nixpkgs version: 15.09.505.7adab11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19478
