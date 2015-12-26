From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A mechanism to make configuration assertions about NixOS configurations
Date: Sat, 26 Dec 2015 12:29:39 +0000
Message-ID: <11911.c167320434@nixpkgs.nixlore.dev>
In-Reply-To: <11911@nixpkgs.nixlore.dev>
References: <11911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11911#issuecomment-167320434
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using code like

```
  assertions = [
    { assertion = !config.services.openssh.passwordAuthentication; message = "no password authentication must be used for ssh"; }
  ];
```

for ages to accomplish that. Why is that approach insufficient for your needs?
