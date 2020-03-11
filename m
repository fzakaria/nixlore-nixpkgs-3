From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run nix-shell
Date: Wed, 11 Mar 2020 05:30:50 +0000
Message-ID: <82149.c597451528@nixpkgs.nixlore.dev>
In-Reply-To: <82149@nixpkgs.nixlore.dev>
References: <82149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82149#issuecomment-597451528
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I find the issue and is related to 
```
 programs.bash.shellAliases = {
    .
    ..
    ...
    exit="clear ; exit";
    ...
  };
```

Once I removed the line issue fixed.
