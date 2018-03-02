From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add enableIfSupported helper
Date: Fri, 02 Mar 2018 17:38:15 +0000
Message-ID: <36226.c369994472@nixpkgs.nixlore.dev>
In-Reply-To: <36226@nixpkgs.nixlore.dev>
References: <36226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36226#issuecomment-369994472
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I understand correctly that in the current Nixpkgs the entire implementation can be
```nix
{
  enableIfSupported = x: if (builtins.tryEval outPath).success then x else null;
  enableIfSupportedLight = x: if x.meta.available then x else null;
  enableAllSupported = builtins.map enableIfSupported;
}
```
or is there a more ambitious plan?
