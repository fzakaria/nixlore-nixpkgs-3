From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How can I undefine a systemd option
Date: Fri, 10 Apr 2020 23:57:59 +0000
Message-ID: <84955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84955
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I would like to document the answer to:_

A NixOS-provided service module I am using sets `systemd.services.someservice.serviceConfig.StartLimitInterval = "somevalue";`.

How can I, in a different module or my top-level config, override that value to disappear completely?

If I try

```
systemd.services.someservice.serviceConfig.StartLimitInterval = null;
```

then it still gets rendered out as

```
[Service]
StartLimitInterval=
```

while I would like it to not render at all (also because I could not find systemd documentation on whether leaving the part after `=` empty has the same effect as the value not being talked about at all; *edit:* it fails with `Failed to parse sec value, ignoring:`).

`mkIf` and `mkMerge` don't seem to help me here (`mkIf false` naturally makes my override not be an override).

How can one do this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84955
