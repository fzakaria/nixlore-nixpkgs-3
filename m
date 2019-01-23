From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciimatics: init at 1.10.0
Date: Wed, 23 Jan 2019 04:34:54 +0000
Message-ID: <54404.c456667145@nixpkgs.nixlore.dev>
In-Reply-To: <54404@nixpkgs.nixlore.dev>
References: <54404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54404#issuecomment-456667145
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright. My research showed that using expect does work to some extent, but you need to setup the terminal information to be a proper emulator. See: https://github.com/dineshkummarc/expect-src/blob/master/example/term_expect for an example. However that will complicate this test setup significantly.

```
  checkPhase = ''
    ${expect}/bin/expect -c '
      spawn nosetests
      interact
      catch wait status
      exit [lindex $status 3]
    '
  '';
```

The above could work if all terminal info was setup, but without it, it results in an non-terminating error where it blocks on: `curses.error: setupterm: could not find terminal`.

Alternatively if someone knows how to use libtsm that could also be an option. Looks like there hasn't always been much work on test harnesses for TUI applications.

I'll just disable tests for now and hope that dvc can make use of it.
