From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CPU frequency is always pushed at max on NixOS
Date: Sat, 22 Oct 2016 15:55:38 +0000
Message-ID: <19757.c255536338@nixpkgs.nixlore.dev>
In-Reply-To: <19757@nixpkgs.nixlore.dev>
References: <19757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19757#issuecomment-255536338
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you figured it out already...
I was about to post that this is what works for me:

```
  powerManagement = {
    enable = true;
    cpuFreqGovernor = "ondemand";
  };
```
