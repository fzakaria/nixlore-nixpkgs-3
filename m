From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.tox not working
Date: Wed, 08 Apr 2020 04:53:53 +0000
Message-ID: <84353.c610750469@nixpkgs.nixlore.dev>
In-Reply-To: <84353@nixpkgs.nixlore.dev>
References: <84353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84353#issuecomment-610750469
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be a common-ish python problem. I just tried to use the package `greg` and:
````
Traceback (most recent call last):
  File "/nix/store/m3jh6lp8p3is9x7p2jdlxvif4v2kd6f4-greg-0.4.7/bin/.greg-wrapped", line 7, in <module>
    from greg.parser import main
  File "/nix/store/m3jh6lp8p3is9x7p2jdlxvif4v2kd6f4-greg-0.4.7/lib/python3.7/site-packages/greg/parser.py", line 22, in <module>
    import greg.commands as commands
  File "/nix/store/m3jh6lp8p3is9x7p2jdlxvif4v2kd6f4-greg-0.4.7/lib/python3.7/site-packages/greg/commands.py", line 24, in <module>
    import greg.classes as c
  File "/nix/store/m3jh6lp8p3is9x7p2jdlxvif4v2kd6f4-greg-0.4.7/lib/python3.7/site-packages/greg/classes.py", line 32, in <module>
    from pkg_resources import resource_filename
ModuleNotFoundError: No module named 'pkg_resources'
````

Same error at the bottom, and the first line also pertains to a wrapper.
This might warrant an issue/later fix higher up the food chain.

**Edit:** add the `dosage` tool to this list.
