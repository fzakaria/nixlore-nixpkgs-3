From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: expose cc-wrapper script
Date: Thu, 22 Aug 2019 17:44:44 +0000
Message-ID: <65813.c524007037@nixpkgs.nixlore.dev>
In-Reply-To: <65813@nixpkgs.nixlore.dev>
References: <65813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65813#issuecomment-524007037
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidtwco
After the change, you should be able to access it via "cc-wrapper" environment variable:
```nix
{
  extraBuildCommands = ''
    wrap compute $cc-wrapper $ccPath/compute
    wrap compute++ $cc-wrapper $ccPath/compute++
  '';
}
```
This change should also allow cc-wrapper script to be easily overridden. If you want you can propose it in a separate PR. I expect, it will be accepted.
