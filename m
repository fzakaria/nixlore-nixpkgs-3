From: "jarlg" <jarlg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/undervolt: correct description of numerical input
Date: Thu, 06 Jun 2019 06:05:27 +0000
Message-ID: <62659.c499361093@nixpkgs.nixlore.dev>
In-Reply-To: <62659@nixpkgs.nixlore.dev>
References: <62659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62659#issuecomment-499361093
X-GitHub-Login: jarlg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course a proper integer type would be best, but it's a breaking change and I don't know how those are dealt with here.

@Synthetica9 Yes, they should be negative integer values. My config:
```
undervolt = {
  enable = true;
  coreOffset = "-80";
  gpuOffset = "-90";
}
```
corresponds to the command `undervolt --core -80 --cache -80 --gpu -80`. (The config links cache and core, but this isn't documented either.)

The values are in mV, which I agree should be documented as well. I suggest updating the text to say "[...] voltage (in mV) [...]".
