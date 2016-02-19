From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Idea: option to make pure wrappers
Date: Fri, 19 Feb 2016 16:39:20 +0000
Message-ID: <13130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13130
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building packages it's easy to test something and only realize later that actually the program depends on XYZ that was in your path. I think this happens quite a lot. Same with environment variables, people install things in services and suddenly SSL don't work anymore.

What if we were to build little wrapper scripts for all of our programs that filter-out any capabilities that  aren't needed by the program ? Maybe add an option in mkDerivation like: 

```
allow = {
  network = true;
  syscalls = [ ];
  env = [ "PATH" "SSL_CERT_FILE" ];
}
```

The wrapper script would work similarly to makeWrapper and maybe also integrate seccomp on Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13130
