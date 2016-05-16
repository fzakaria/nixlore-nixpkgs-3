From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paxmarks aren't applied
Date: Mon, 16 May 2016 06:49:59 +0000
Message-ID: <15492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15492
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, `firefox` is supposed to have the `m` flag, but `paxctl -v` reports

```
- PaX flags: -------x-e-- [/nix/store/...-firefox-unwrapped-46.0.1/lib/firefox-46.0.1/firefox]
        RANDEXEC is disabled
        EMUTRAMP is disabled
```

Using `paxctl` directly works, however. I previously believed flags didn't work because ELF header markings are disabled in the default grsecurity config, but looks like they aren't applied at all.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15492
