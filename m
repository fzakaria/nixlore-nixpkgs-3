From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.17.14 -> 2.17.20
Date: Sun, 23 Dec 2018 07:04:43 +0000
Message-ID: <52681.c449618684@nixpkgs.nixlore.dev>
In-Reply-To: <52681@nixpkgs.nixlore.dev>
References: <52681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52681#issuecomment-449618684
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I was too quick... it crashes.
```
2018-12-23 08:00 DEBUG    manager                       Figuring out config load paths
2018-12-23 08:00 DEBUG    manager                       Found config: /.../.flexget/config.yml
2018-12-23 08:00 DEBUG    manager                       Config file /.../.flexget/config.yml selected
2018-12-23 08:00 CRITICAL task          tv_feeds_lq     BUG: Unhandled error in plugin series: bad escape \w at position 5
Traceback (most recent call last):
  File "/nix/store/9vcy8i7mcwmcp486krc22v7851spcdqj-python3-3.7.1/lib/python3.7/sre_parse.py", line 1021, in parse_template
    this = chr(ESCAPES[this][1])
KeyError: '\\w'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/0kn8ifx9827h58hbkkf4kpna2w3j7gam-FlexGet-2.17.20/lib/python3.7/site-packages/flexget/task.py", line 486, in __run_plugin
    return method(*args, **kwargs)
  File "/nix/store/0kn8ifx9827h58hbkkf4kpna2w3j7gam-FlexGet-2.17.20/lib/python3.7/site-packages/flexget/event.py", line 23, in __call__
    return self.func(*args, **kwargs)
  File "/nix/store/0kn8ifx9827h58hbkkf4kpna2w3j7gam-FlexGet-2.17.20/lib/python3.7/site-packages/flexget/plugins/filter/series.py", line 1621, in on_task_metainfo
    parsed = parser.parse_series(entry['title'])
  File "/nix/store/0kn8ifx9827h58hbkkf4kpna2w3j7gam-FlexGet-2.17.20/lib/python3.7/site-packages/flexget/plugins/parsers/plugin_parsing.py", line 74, in parse_series
    return parser.parse_series(data, name=name, **kwargs)
  File "/nix/store/0kn8ifx9827h58hbkkf4kpna2w3j7gam-FlexGet-2.17.20/lib/python3.7/site-packages/flexget/plugins/parsers/parser_internal.py", line 54, in parse_series
    parser.parse(data)
  File "/nix/store/0kn8ifx9827h58hbkkf4kpna2w3j7gam-FlexGet-2.17.20/lib/python3.7/site-packages/flexget/utils/titles/series.py", line 225, in parse
    name_to_re(name, self.ignore_prefixes, self) for name in [self.name] + self.alternate_names)
  File "/nix/store/0kn8ifx9827h58hbkkf4kpna2w3j7gam-FlexGet-2.17.20/lib/python3.7/site-packages/flexget/utils/tools.py", line 205, in __init__
    list.__init__(self, *args, **kwargs)
  File "/nix/store/0kn8ifx9827h58hbkkf4kpna2w3j7gam-FlexGet-2.17.20/lib/python3.7/site-packages/flexget/utils/titles/series.py", line 225, in <genexpr>
    name_to_re(name, self.ignore_prefixes, self) for name in [self.name] + self.alternate_names)
  File "/nix/store/0kn8ifx9827h58hbkkf4kpna2w3j7gam-FlexGet-2.17.20/lib/python3.7/site-packages/flexget/plugins/parsers/parser_common.py", line 85, in name_to_re
    res = re.sub(' +', blank + '*', res, re.UNICODE)
  File "/nix/store/9vcy8i7mcwmcp486krc22v7851spcdqj-python3-3.7.1/lib/python3.7/re.py", line 192, in sub
    return _compile(pattern, flags).sub(repl, string, count)
  File "/nix/store/9vcy8i7mcwmcp486krc22v7851spcdqj-python3-3.7.1/lib/python3.7/re.py", line 309, in _subx
    template = _compile_repl(template, pattern)
  File "/nix/store/9vcy8i7mcwmcp486krc22v7851spcdqj-python3-3.7.1/lib/python3.7/re.py", line 300, in _compile_repl
    return sre_parse.parse_template(repl, pattern)
  File "/nix/store/9vcy8i7mcwmcp486krc22v7851spcdqj-python3-3.7.1/lib/python3.7/sre_parse.py", line 1024, in parse_template
    raise s.error('bad escape %s' % this, len(this))
re.error: bad escape \w at position 5
```
