From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Wed, 21 Mar 2018 05:46:23 +0000
Message-ID: <37316.c374839152@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-374839152
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj When I run
``/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py install en-US``

I get
```
Traceback (most recent call last):
  File "/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/lib/python3.6/site-packages/qutebrowser/browser/webengine/spell.py", line 43, in dictionary_dir
    path = standarddir.data()
  File "/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/lib/python3.6/site-packages/qutebrowser/utils/standarddir.py", line 139, in data
    return _locations[Location.data]
KeyError: <Location.data: 3>

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py", line 281, in <module>
    main()
  File "/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py", line 264, in main
    languages = available_languages()
  File "/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py", line 184, in available_languages
    for code, name in lang_map.items()
  File "/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py", line 185, in <listcomp>
    if code in code2file
  File "<attrs generated init efad0138208ca86f2b346d11f55e255af25a51d5>", line 7, in __init__
  File "/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/share/qutebrowser/scripts/dictcli.py", line 67, in __attrs_post_init__
    self.local_filename = spell.local_filename(self.code)
  File "/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/lib/python3.6/site-packages/qutebrowser/browser/webengine/spell.py", line 69, in local_filename
    all_installed = local_files(code)
  File "/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/lib/python3.6/site-packages/qutebrowser/browser/webengine/spell.py", line 53, in local_files
    pathname = os.path.join(dictionary_dir(), '{}*.bdic'.format(code))
  File "/nix/store/5bd16z932m2x2ndksifsxk7gna600rzv-qutebrowser-1.2.0/lib/python3.6/site-packages/qutebrowser/browser/webengine/spell.py", line 46, in dictionary_dir
    data = os.getenv('XDG_DATA_HOME', default)
NameError: name 'default' is not defined

```
