From: "CharlesHD" <CharlesHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH X forwarding broken
Date: Wed, 05 Oct 2016 08:55:06 +0000
Message-ID: <19246.c251619202@nixpkgs.nixlore.dev>
In-Reply-To: <19246@nixpkgs.nixlore.dev>
References: <19246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19246#issuecomment-251619202
X-GitHub-Login: CharlesHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the exact same issue.
I tried in `configuration.nix` : 

```
programs.ssh.forwardX11 = true;
programs.ssh.setXAuthLocation = true;
```

but both fail : `nix-rebuild switch` refuses to perform because XAuth location is not set.
Seems like setXAuthLocation is set to false somewhere else later.
