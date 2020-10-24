From: "cprussin" <cprussin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions for generating hashed passwords for mosquitto are incorrect
Date: Sat, 24 Oct 2020 05:26:41 +0000
Message-ID: <27996.c715721731@nixpkgs.nixlore.dev>
In-Reply-To: <27996@nixpkgs.nixlore.dev>
References: <27996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27996#issuecomment-715721731
X-GitHub-Login: cprussin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 

```
$ echo test | mosquitto_passwd -c -b /dev/stdin passwd test
Error: -c argument given but password file or username missing.

$ echo test | mosquitto_passwd -b -c /dev/stdin passwd test
Error: -b argument given but password file, username or password missing.
```

I don't see any indication that there's any way to use `mosqitto_passwd` on stdin/stdout correctly.
