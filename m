From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Fri, 26 Dec 2014 21:14:37 +0000
Message-ID: <5466.c68158428@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68158428
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't follow. Even without this PR, users can still `"sudo MODULE_DIR=/something/bad modprobe`. 

If sudo is configured to allow a specific list of programs, it will 
reject attempts to pass extra environment variables.

I tried to check, and got this:

```
sudo: sorry, you are not allowed to set the following environment variables: A
```

Default configuration of sudo on Ubuntu is to allow everything via sudo
to some users; but this is not the only use of sudo; neither it is the
original intent of sudo.
