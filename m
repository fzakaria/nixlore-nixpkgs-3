From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE module should allow editing backend configs
Date: Thu, 04 Feb 2021 17:41:55 +0000
Message-ID: <17411.c773486620@nixpkgs.nixlore.dev>
In-Reply-To: <17411@nixpkgs.nixlore.dev>
References: <17411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17411#issuecomment-773486620
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this and it works for me. Does your scanner works with sane-airscan on Arch? Is NixOS sane-airscan older version?

```
    hardware.sane =
      { enable = true;
      extraBackends = [ sane-airscan ];
    };
    services.saned.enable = true;
```
