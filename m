From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Home Assistant
Date: Sat, 13 Jan 2018 22:18:36 +0000
Message-ID: <33675.c357471639@nixpkgs.nixlore.dev>
In-Reply-To: <33675@nixpkgs.nixlore.dev>
References: <33675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33675#issuecomment-357471639
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone ahead and tried running `hass --open-ui` but got many errors about modules that could not be found.
Therefore I packaged
- [netdisco](https://github.com/home-assistant/netdisco),
- [user-agents](https://github.com/selwin/python-user-agents) and last but not least
- [home-assistant-frontend](https://github.com/home-assistant/home-assistant-polymer)

For the last one, I use PyPI and avoid generating any JS, CSS and HTML foo from source.

user-agents depends on [ua-parser](https://github.com/ua-parser/uap-python), whose test I was not able to make run. They require to fetch a submodule but then still some errors occur, e.g.
```
======================================================================
ERROR: _regexes (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: _regexes
Traceback (most recent call last):
  File "/nix/store/4wqa1whb42khic67rv9jgip30nxmaii8-python3-3.6.4/lib/python3.6/unittest/loader.py", line 153, in loadTestsFromName
    module = __import__(module_name)
  File "/tmp/nix-build-python3.6-ua-parser-0.7.3.drv-0/ua-parser-0.7.3/ua_parser/_regexes.py", line 8, in <module>
    from .user_agent_parser import (
  File "/tmp/nix-build-python3.6-ua-parser-0.7.3.drv-0/ua-parser-0.7.3/ua_parser/user_agent_parser.py", line 549, in <module>
    from ._regexes import USER_AGENT_PARSERS, DEVICE_PARSERS, OS_PARSERS
ImportError: cannot import name 'USER_AGENT_PARSERS'
```
Plus, I added some already packaged python packages to home-assistant's `propagatedBuildInputs`.

You can find the changes here: https://github.com/NixOS/nixpkgs/compare/master...dotlambda:home-assistant-old
I'm now able to run `hass --open-ui` without any errors and with `--skip-pip` enabled.

What do you think, @FRidh? Should I make PRs for the 4 new python modules?
I would of course still have to add meta blocks.
