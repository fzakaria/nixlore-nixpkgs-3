From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codespell: init at 1.15.0
Date: Tue, 25 Jun 2019 20:41:39 +0000
Message-ID: <63673.c505614296@nixpkgs.nixlore.dev>
In-Reply-To: <63673@nixpkgs.nixlore.dev>
References: <63673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63673#issuecomment-505614296
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are pretty simple to enable:

```
  checkInputs = [ pytest chardet ];
  checkPhase = ''
    # we don't want to be affected by the presence of these
    rm -r codespell_lib setup.cfg
    # test_command assumes too much about the execution environment
    pytest --pyargs codespell_lib.tests -k "not test_command"
  '';
```
