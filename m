From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geckodriver version incompatible to Firefox version
Date: Thu, 15 Nov 2018 02:30:03 +0000
Message-ID: <50380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50380
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixos-18.09 (and nixpgks master and everything in-between) currently ships Firefox 63.0 and geckodriver "unstable-2018-02-24" (which claims to be 0.19.1 when called with `--version`).

According to https://firefox-source-docs.mozilla.org/testing/geckodriver/geckodriver/Support.html#supported-platforms geckodriver &ge; 0.21 is needed to be compatible with Firefox > 62.

### Steps to reproduce

1. `nix run nixpkgs.geckodriver nixpkgs.python36 nixpkgs.firefox`
2. `python3.6 -m venv virtualenv`
3. `source virtualenv/bin/activate`
4. `pip install "selenium<4"`
5. `python3.6 -c 'from selenium import webdriver; webdriver.Firefox()'`

#### Expected

* last command runs with exit code `0` and without any terminal output
* opens an empty firefox window:
    ![bildschirmfoto von 2018-12-10 11-17-55](https://user-images.githubusercontent.com/97746/49726079-7509a000-fc6d-11e8-8c55-0c7a18247e40.png)

#### Observed

* last command runs with exit code `0` and the following terminal output
    ```
    Traceback (most recent call last):
      File "<string>", line 1, in <module>
      File "/home/das-g/dev/tdd/python-tdd-book/virtualenv/lib/python3.6/site-packages/selenium/webdriver/firefox/webdriver.py", line 174, in __init__
        keep_alive=True)
      File "/home/das-g/dev/tdd/python-tdd-book/virtualenv/lib/python3.6/site-packages/selenium/webdriver/remote/webdriver.py", line 157, in __init__
        self.start_session(capabilities, browser_profile)
      File "/home/das-g/dev/tdd/python-tdd-book/virtualenv/lib/python3.6/site-packages/selenium/webdriver/remote/webdriver.py", line 252, in start_session
        response = self.execute(Command.NEW_SESSION, parameters)
      File "/home/das-g/dev/tdd/python-tdd-book/virtualenv/lib/python3.6/site-packages/selenium/webdriver/remote/webdriver.py", line 321, in execute
        self.error_handler.check_response(response)
      File "/home/das-g/dev/tdd/python-tdd-book/virtualenv/lib/python3.6/site-packages/selenium/webdriver/remote/errorhandler.py", line 242, in check_response
        raise exception_class(message, screen, stacktrace)
    selenium.common.exceptions.WebDriverException: Message: newSession
    ```
* no Firefox window is being opened

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1228.a4c4cbb613c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1228.a4c4cbb613c"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50380
