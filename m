From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to enable the fwupd-service after upgrade to 1.0.4
Date: Sun, 18 Feb 2018 15:38:10 +0000
Message-ID: <35072.c366524575@nixpkgs.nixlore.dev>
In-Reply-To: <35072@nixpkgs.nixlore.dev>
References: <35072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35072#issuecomment-366524575
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Could you try adding the following to the fwupd expression?

```
  chechPhase = ''
    meson test --print-errorlogs
  '';
```

The test failure is very weird. I got one `TIMEOUT` yesterday when trying to build it locally but it has ran `OK` ever since (tried ~6 six more times). All tests are also `OK` for @GrahamCfBorg but only for the `build` command – the `test` command `FAIL`s consistently instead.
