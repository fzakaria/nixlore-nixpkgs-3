From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [19.03] LiteCLI fails to build
Date: Thu, 04 Apr 2019 18:48:37 +0000
Message-ID: <58983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58983
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

LiteCLI, a CLI interface for SQLite, fails to build on 19.03 because of several test failures.

@Scriptkiddi

### Steps to reproduce
```
$ nix-shell -p litecli
```
## Technical details

Build output
```
$ nix-shell -p litecli 
these derivations will be built:
  /nix/store/p80kb3qb6i2zaik9pkf32cysn44v54m8-litecli-1.0.0.drv
building '/nix/store/p80kb3qb6i2zaik9pkf32cysn44v54m8-litecli-1.0.0.drv'...
unpacking sources
unpacking source archive /nix/store/yckhaxnphvxqdkaalw3kk9bf9qn4wbyv-litecli-1.0.0.tar.gz
source root is litecli-1.0.0
setting SOURCE_DATE_EPOCH to timestamp 1546574923 of file litecli-1.0.0/setup.cfg
patching sources
configuring
building
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/litecli
copying litecli/sqlexecute.py -> build/lib/litecli
copying litecli/sqlcompleter.py -> build/lib/litecli
copying litecli/main.py -> build/lib/litecli
copying litecli/lexer.py -> build/lib/litecli
copying litecli/key_bindings.py -> build/lib/litecli
copying litecli/encodingutils.py -> build/lib/litecli
copying litecli/config.py -> build/lib/litecli
copying litecli/completion_refresher.py -> build/lib/litecli
copying litecli/compat.py -> build/lib/litecli
copying litecli/clitoolbar.py -> build/lib/litecli
copying litecli/clistyle.py -> build/lib/litecli
copying litecli/clibuffer.py -> build/lib/litecli
copying litecli/__init__.py -> build/lib/litecli
creating build/lib/litecli/packages
copying litecli/packages/prompt_utils.py -> build/lib/litecli/packages
copying litecli/packages/parseutils.py -> build/lib/litecli/packages
copying litecli/packages/filepaths.py -> build/lib/litecli/packages
copying litecli/packages/completion_engine.py -> build/lib/litecli/packages
copying litecli/packages/__init__.py -> build/lib/litecli/packages
creating build/lib/litecli/packages/special
copying litecli/packages/special/utils.py -> build/lib/litecli/packages/special
copying litecli/packages/special/main.py -> build/lib/litecli/packages/special
copying litecli/packages/special/iocommands.py -> build/lib/litecli/packages/special
copying litecli/packages/special/favoritequeries.py -> build/lib/litecli/packages/special
copying litecli/packages/special/dbcommands.py -> build/lib/litecli/packages/special
copying litecli/packages/special/__init__.py -> build/lib/litecli/packages/special
copying litecli/liteclirc -> build/lib/litecli
copying litecli/AUTHORS -> build/lib/litecli
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/AUTHORS -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/liteclirc -> build/bdist.linux-x86_64/wheel/litecli
creating build/bdist.linux-x86_64/wheel/litecli/packages
creating build/bdist.linux-x86_64/wheel/litecli/packages/special
copying build/lib/litecli/packages/special/__init__.py -> build/bdist.linux-x86_64/wheel/litecli/packages/special
copying build/lib/litecli/packages/special/dbcommands.py -> build/bdist.linux-x86_64/wheel/litecli/packages/special
copying build/lib/litecli/packages/special/favoritequeries.py -> build/bdist.linux-x86_64/wheel/litecli/packages/special
copying build/lib/litecli/packages/special/iocommands.py -> build/bdist.linux-x86_64/wheel/litecli/packages/special
copying build/lib/litecli/packages/special/main.py -> build/bdist.linux-x86_64/wheel/litecli/packages/special
copying build/lib/litecli/packages/special/utils.py -> build/bdist.linux-x86_64/wheel/litecli/packages/special
copying build/lib/litecli/packages/__init__.py -> build/bdist.linux-x86_64/wheel/litecli/packages
copying build/lib/litecli/packages/completion_engine.py -> build/bdist.linux-x86_64/wheel/litecli/packages
copying build/lib/litecli/packages/filepaths.py -> build/bdist.linux-x86_64/wheel/litecli/packages
copying build/lib/litecli/packages/parseutils.py -> build/bdist.linux-x86_64/wheel/litecli/packages
copying build/lib/litecli/packages/prompt_utils.py -> build/bdist.linux-x86_64/wheel/litecli/packages
copying build/lib/litecli/__init__.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/clibuffer.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/clistyle.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/clitoolbar.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/compat.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/completion_refresher.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/config.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/encodingutils.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/key_bindings.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/lexer.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/main.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/sqlcompleter.py -> build/bdist.linux-x86_64/wheel/litecli
copying build/lib/litecli/sqlexecute.py -> build/bdist.linux-x86_64/wheel/litecli
running install_egg_info
running egg_info
writing litecli.egg-info/PKG-INFO
writing dependency_links to litecli.egg-info/dependency_links.txt
writing entry points to litecli.egg-info/entry_points.txt
writing requirements to litecli.egg-info/requires.txt
writing top-level names to litecli.egg-info/top_level.txt
reading manifest file 'litecli.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'litecli.egg-info/SOURCES.txt'
Copying litecli.egg-info to build/bdist.linux-x86_64/wheel/litecli-1.0.0-py3.7.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/litecli-1.0.0.dist-info/WHEEL
creating 'dist/litecli-1.0.0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'litecli/AUTHORS'
adding 'litecli/__init__.py'
adding 'litecli/clibuffer.py'
adding 'litecli/clistyle.py'
adding 'litecli/clitoolbar.py'
adding 'litecli/compat.py'
adding 'litecli/completion_refresher.py'
adding 'litecli/config.py'
adding 'litecli/encodingutils.py'
adding 'litecli/key_bindings.py'
adding 'litecli/lexer.py'
adding 'litecli/liteclirc'
adding 'litecli/main.py'
adding 'litecli/sqlcompleter.py'
adding 'litecli/sqlexecute.py'
adding 'litecli/packages/__init__.py'
adding 'litecli/packages/completion_engine.py'
adding 'litecli/packages/filepaths.py'
adding 'litecli/packages/parseutils.py'
adding 'litecli/packages/prompt_utils.py'
adding 'litecli/packages/special/__init__.py'
adding 'litecli/packages/special/dbcommands.py'
adding 'litecli/packages/special/favoritequeries.py'
adding 'litecli/packages/special/iocommands.py'
adding 'litecli/packages/special/main.py'
adding 'litecli/packages/special/utils.py'
adding 'litecli-1.0.0.dist-info/LICENSE'
adding 'litecli-1.0.0.dist-info/METADATA'
adding 'litecli-1.0.0.dist-info/WHEEL'
adding 'litecli-1.0.0.dist-info/entry_points.txt'
adding 'litecli-1.0.0.dist-info/top_level.txt'
adding 'litecli-1.0.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
installing
/build/litecli-1.0.0/dist /build/litecli-1.0.0
Processing ./litecli-1.0.0-py2.py3-none-any.whl
Requirement already satisfied: configobj>=5.0.5 in /nix/store/0w0py9sa3912782fnir4qi3hwlbnaf0j-python3.7-configobj-5.0.6/lib/python3.7/site-packages (from litecli==1.0.0) (5.0.6)
Requirement already satisfied: Pygments>=1.6 in /nix/store/c99kxx56zni1bc3cv2w2cgzdg5054334-python3.7-Pygments-2.3.1/lib/python3.7/site-packages (from litecli==1.0.0) (2.3.1)
Requirement already satisfied: prompt-toolkit<2.1.0,>=2.0.0 in /nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages (from litecli==1.0.0) (2.0.9)
Requirement already satisfied: cli-helpers[styles]>=1.0.1 in /nix/store/fn1qm0jikx0wxabaajwrld4c8x913kna-python3.7-cli_helpers-1.1.0/lib/python3.7/site-packages (from litecli==1.0.0) (1.1.0)
Requirement already satisfied: sqlparse<0.3.0,>=0.2.2 in /nix/store/lmr5zlb5cn88m6dbxy184bl4m4m3wjp1-python3.7-sqlparse-0.2.4/lib/python3.7/site-packages (from litecli==1.0.0) (0.2.4)
Requirement already satisfied: click>=4.1 in /nix/store/8vb16vb9d27171gxxzzsljlpvsgpdmy6-python3.7-click-7.0/lib/python3.7/site-packages (from litecli==1.0.0) (7.0)
Requirement already satisfied: six in /nix/store/7xmnp58nskq5im960xdbw5x7461wssm3-python3.7-six-1.12.0/lib/python3.7/site-packages (from configobj>=5.0.5->litecli==1.0.0) (1.12.0)
Requirement already satisfied: wcwidth in /nix/store/jpdbhsdsj8xk9hqvh07v5jn4zjhkx12q-python3.7-wcwidth-0.1.7/lib/python3.7/site-packages (from prompt-toolkit<2.1.0,>=2.0.0->litecli==1.0.0) (0.1.7)
Requirement already satisfied: tabulate[widechars]>=0.8.2 in /nix/store/rpb6m3md3jb34kxh6ykx2qwlbcp6wjcs-python3.7-tabulate-0.8.3/lib/python3.7/site-packages (from cli-helpers[styles]>=1.0.1->litecli==1.0.0) (0.8.3)
Requirement already satisfied: terminaltables>=3.0.0 in /nix/store/l09pyj0r81nmmnawzpdhcalz9vfkyckp-python3.7-terminaltables-3.1.0/lib/python3.7/site-packages (from cli-helpers[styles]>=1.0.1->litecli==1.0.0) (3.1.0)
Installing collected packages: litecli
  The script litecli is installed in '/nix/store/hhwmlrn642r4npyr05k5qif2rh9rjmpd-litecli-1.0.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed litecli-1.0.0
/build/litecli-1.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hhwmlrn642r4npyr05k5qif2rh9rjmpd-litecli-1.0.0
strip is /nix/store/0y7jmqnj48ikjh37n3dl9kqw9hnn68nq-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hhwmlrn642r4npyr05k5qif2rh9rjmpd-litecli-1.0.0/lib  /nix/store/hhwmlrn642r4npyr05k5qif2rh9rjmpd-litecli-1.0.0/bin
patching script interpreter paths in /nix/store/hhwmlrn642r4npyr05k5qif2rh9rjmpd-litecli-1.0.0
checking for references to /build/ in /nix/store/hhwmlrn642r4npyr05k5qif2rh9rjmpd-litecli-1.0.0...
Rewriting #!/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/bin/python3.7 to #!/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2
wrapping `/nix/store/hhwmlrn642r4npyr05k5qif2rh9rjmpd-litecli-1.0.0/bin/litecli'...
running install tests
running test
running egg_info
writing litecli.egg-info/PKG-INFO
writing dependency_links to litecli.egg-info/dependency_links.txt
writing entry points to litecli.egg-info/entry_points.txt
writing requirements to litecli.egg-info/requires.txt
writing top-level names to litecli.egg-info/top_level.txt
reading manifest file 'litecli.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'litecli.egg-info/SOURCES.txt'
running build_ext
============================= test session starts ==============================
platform linux -- Python 3.7.2, pytest-4.2.1, py-1.7.0, pluggy-0.8.1
rootdir: /build/litecli-1.0.0, inifile: setup.cfg
collected 195 items

litecli/packages/special/utils.py .                                      [  0%]
tests/test_clistyle.py ss                                                [  1%]
tests/test_completion_engine.py ........................................ [ 22%]
....................x..............................................      [ 56%]
tests/test_completion_refresher.py ....                                  [ 58%]
tests/test_dbspecial.py ....                                             [ 60%]
tests/test_main.py .........                                             [ 65%]
tests/test_parseutils.py .............X.........                         [ 76%]
tests/test_prompt_utils.py .                                             [ 77%]
tests/test_smart_completion_public_schema_only.py FFFFFFFFFFFFFFFFFFFFFF [ 88%]
                                                                         [ 88%]
tests/test_sqlexecute.py ................/build/litecli-1.0.0/tests
/build/litecli-1.0.0
......                          [100%]

=================================== FAILURES ===================================
_________________________ test_empty_string_completion _________________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff548c780>
complete_event = <Mock id='140737308576120'>

    def test_empty_string_completion(completer, complete_event):
        text = ""
        position = 0
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737308576120'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff548c780>
position   = 0
text       = ''

tests/test_smart_completion_public_schema_only.py:49:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='ABORT', start_position=0, display=FormattedText([('', 'ABORT')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='ABORT', start_position=0, display=FormattedText([('', 'ABORT')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________________ test_select_keyword_completion ________________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5536668>
complete_event = <Mock id='140737309272384'>

    def test_select_keyword_completion(completer, complete_event):
        text = "SEL"
        position = len("SEL")
        result = completer.get_completions(
            Document(text=text, cursor_position=position), complete_event
        )
>       assert set(result) == set([Completion(text="SELECT", start_position=-3)])

complete_event = <Mock id='140737309272384'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5536668>
position   = 3
result     = [Completion(text='SELECT', start_position=-3, display=FormattedText([('', 'SELECT')]))]
text       = 'SEL'

tests/test_smart_completion_public_schema_only.py:61:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='SELECT', start_position=-3, display=FormattedText([('', 'SELECT')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='SELECT', start_position=-3, display=FormattedText([('', 'SELECT')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
____________________________ test_table_completion _____________________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5458b38>
complete_event = <Mock id='140737308363352'>

    def test_table_completion(completer, complete_event):
        text = "SELECT * FROM "
        position = len(text)
        result = completer.get_completions(
            Document(text=text, cursor_position=position), complete_event
        )
>       assert set(result) == set(
            [
                Completion(text="users", start_position=0),
                Completion(text="`select`", start_position=0),
                Completion(text="`réveillé`", start_position=0),
                Completion(text="orders", start_position=0),
            ]
        )

complete_event = <Mock id='140737308363352'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5458b38>
position   = 14
result     = [Completion(text='`réveillé`', start_position=0, display=FormattedText([('', '`réveillé`')])), Completion(text='`selec...y=FormattedText([('', 'orders')])), Completion(text='users', start_position=0, display=FormattedText([('', 'users')]))]
text       = 'SELECT * FROM '

tests/test_smart_completion_public_schema_only.py:70:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='`réveillé`', start_position=0, display=FormattedText([('', '`réveillé`')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='`réveillé`', start_position=0, display=FormattedText([('', '`réveillé`')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________________ test_function_name_completion _________________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff56492b0>
complete_event = <Mock id='140737313705208'>

    def test_function_name_completion(completer, complete_event):
        text = "SELECT MA"
        position = len("SELECT MA")
        result = completer.get_completions(
            Document(text=text, cursor_position=position), complete_event
        )
>       assert set(result) == set(
            [
                Completion(text="MAX", start_position=-2),
                Completion(text="MATCH", start_position=-2),
            ]
        )

complete_event = <Mock id='140737313705208'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff56492b0>
position   = 9
result     = [Completion(text='MAX', start_position=-2, display=FormattedText([('', 'MAX')])), Completion(text='MATCH', start_position=-2, display=FormattedText([('', 'MATCH')]))]
text       = 'SELECT MA'

tests/test_smart_completion_public_schema_only.py:86:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='MAX', start_position=-2, display=FormattedText([('', 'MAX')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='MAX', start_position=-2, display=FormattedText([('', 'MAX')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________________ test_suggested_column_names __________________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff552ce80>
complete_event = <Mock id='140737313667112'>

    def test_suggested_column_names(completer, complete_event):
        """Suggest column and function names when selecting from table.

        :param completer:
        :param complete_event:
        :return:

        """
        text = "SELECT  from users"
        position = len("SELECT ")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737313667112'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff552ce80>
position   = 7
text       = 'SELECT  from users'

tests/test_smart_completion_public_schema_only.py:106:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
___________________ test_suggested_column_names_in_function ____________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff54917f0>
complete_event = <Mock id='140737308594584'>

    def test_suggested_column_names_in_function(completer, complete_event):
        """Suggest column and function names when selecting multiple columns from
        table.

        :param completer:
        :param complete_event:
        :return:

        """
        text = "SELECT MAX( from users"
        position = len("SELECT MAX(")
        result = completer.get_completions(
            Document(text=text, cursor_position=position), complete_event
        )
>       assert set(result) == set(
            [
                Completion(text="*", start_position=0),
                Completion(text="id", start_position=0),
                Completion(text="email", start_position=0),
                Completion(text="first_name", start_position=0),
                Completion(text="last_name", start_position=0),
            ]
        )

complete_event = <Mock id='140737308594584'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff54917f0>
position   = 11
result     = [Completion(text='*', start_position=0, display=FormattedText([('', '*')])), Completion(text='email', start_position=0...rmattedText([('', 'id')])), Completion(text='last_name', start_position=0, display=FormattedText([('', 'last_name')]))]
text       = 'SELECT MAX( from users'

tests/test_smart_completion_public_schema_only.py:139:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
__________________ test_suggested_column_names_with_table_dot __________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5997198>
complete_event = <Mock id='140737313864728'>

    def test_suggested_column_names_with_table_dot(completer, complete_event):
        """Suggest column names on table name and dot.

        :param completer:
        :param complete_event:
        :return:

        """
        text = "SELECT users. from users"
        position = len("SELECT users.")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737313864728'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5997198>
position   = 13
text       = 'SELECT users. from users'

tests/test_smart_completion_public_schema_only.py:162:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
____________________ test_suggested_column_names_with_alias ____________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff54587f0>
complete_event = <Mock id='140737308360776'>

    def test_suggested_column_names_with_alias(completer, complete_event):
        """Suggest column names on table alias and dot.

        :param completer:
        :param complete_event:
        :return:

        """
        text = "SELECT u. from users u"
        position = len("SELECT u.")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737308360776'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff54587f0>
position   = 9
text       = 'SELECT u. from users u'

tests/test_smart_completion_public_schema_only.py:188:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_____________________ test_suggested_multiple_column_names _____________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff551f1d0>
complete_event = <Mock id='140737309271376'>

    def test_suggested_multiple_column_names(completer, complete_event):
        """Suggest column and function names when selecting multiple columns from
        table.

        :param completer:
        :param complete_event:
        :return:

        """
        text = "SELECT id,  from users u"
        position = len("SELECT id, ")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737309271376'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff551f1d0>
position   = 11
text       = 'SELECT id,  from users u'

tests/test_smart_completion_public_schema_only.py:215:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_______________ test_suggested_multiple_column_names_with_alias ________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5645438>
complete_event = <Mock id='140737310383184'>

    def test_suggested_multiple_column_names_with_alias(completer, complete_event):
        """Suggest column names on table alias and dot when selecting multiple
        columns from table.

        :param completer:
        :param complete_event:
        :return:

        """
        text = "SELECT u.id, u. from users u"
        position = len("SELECT u.id, u.")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737310383184'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5645438>
position   = 15
text       = 'SELECT u.id, u. from users u'

tests/test_smart_completion_public_schema_only.py:245:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________ test_suggested_multiple_column_names_with_dot _________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff57119e8>
complete_event = <Mock id='140737313705264'>

    def test_suggested_multiple_column_names_with_dot(completer, complete_event):
        """Suggest column names on table names and dot when selecting multiple
        columns from table.

        :param completer:
        :param complete_event:
        :return:

        """
        text = "SELECT users.id, users. from users u"
        position = len("SELECT users.id, users.")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737313705264'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff57119e8>
position   = 23
text       = 'SELECT users.id, users. from users u'

tests/test_smart_completion_public_schema_only.py:272:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_______________________ test_suggested_aliases_after_on ________________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff55e9cc0>
complete_event = <Mock id='140737310006520'>

    def test_suggested_aliases_after_on(completer, complete_event):
        text = "SELECT u.name, o.id FROM users u JOIN orders o ON "
        position = len("SELECT u.name, o.id FROM users u JOIN orders o ON ")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737310006520'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff55e9cc0>
position   = 50
text       = 'SELECT u.name, o.id FROM users u JOIN orders o ON '

tests/test_smart_completion_public_schema_only.py:291:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='o', start_position=0, display=FormattedText([('', 'o')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='o', start_position=0, display=FormattedText([('', 'o')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
__________________ test_suggested_aliases_after_on_right_side __________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff56499b0>
complete_event = <Mock id='140737310396656'>

    def test_suggested_aliases_after_on_right_side(completer, complete_event):
        text = "SELECT u.name, o.id FROM users u JOIN orders o ON o.user_id = "
        position = len("SELECT u.name, o.id FROM users u JOIN orders o ON o.user_id = ")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737310396656'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff56499b0>
position   = 62
text       = 'SELECT u.name, o.id FROM users u JOIN orders o ON o.user_id = '

tests/test_smart_completion_public_schema_only.py:304:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='o', start_position=0, display=FormattedText([('', 'o')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='o', start_position=0, display=FormattedText([('', 'o')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________________ test_suggested_tables_after_on ________________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff55e9748>
complete_event = <Mock id='140737310003664'>

    def test_suggested_tables_after_on(completer, complete_event):
        text = "SELECT users.name, orders.id FROM users JOIN orders ON "
        position = len("SELECT users.name, orders.id FROM users JOIN orders ON ")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737310003664'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff55e9748>
position   = 55
text       = 'SELECT users.name, orders.id FROM users JOIN orders ON '

tests/test_smart_completion_public_schema_only.py:317:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='orders', start_position=0, display=FormattedText([('', 'orders')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='orders', start_position=0, display=FormattedText([('', 'orders')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
__________________ test_suggested_tables_after_on_right_side ___________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5967cc0>
complete_event = <Mock id='140737309273504'>

    def test_suggested_tables_after_on_right_side(completer, complete_event):
        text = "SELECT users.name, orders.id FROM users JOIN orders ON orders.user_id = "
        position = len(
            "SELECT users.name, orders.id FROM users JOIN orders ON orders.user_id = "
        )
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737309273504'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5967cc0>
position   = 72
text       = 'SELECT users.name, orders.id FROM users JOIN orders ON orders.user_id = '

tests/test_smart_completion_public_schema_only.py:335:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='orders', start_position=0, display=FormattedText([('', 'orders')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='orders', start_position=0, display=FormattedText([('', 'orders')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________________ test_table_names_after_from __________________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5978fd0>
complete_event = <Mock id='140737313736688'>

    def test_table_names_after_from(completer, complete_event):
        text = "SELECT * FROM "
        position = len("SELECT * FROM ")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737313736688'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5978fd0>
position   = 14
text       = 'SELECT * FROM '

tests/test_smart_completion_public_schema_only.py:351:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='`réveillé`', start_position=0, display=FormattedText([('', '`réveillé`')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='`réveillé`', start_position=0, display=FormattedText([('', '`réveillé`')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________________ test_auto_escaped_col_names __________________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5458c88>
complete_event = <Mock id='140737308595032'>

    def test_auto_escaped_col_names(completer, complete_event):
        text = "SELECT  from `select`"
        position = len("SELECT ")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737308595032'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5458c88>
position   = 7
text       = 'SELECT  from `select`'

tests/test_smart_completion_public_schema_only.py:369:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________________ test_un_escaped_table_names __________________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff59789e8>
complete_event = <Mock id='140737308504528'>

    def test_un_escaped_table_names(completer, complete_event):
        text = "SELECT  from réveillé"
        position = len("SELECT ")
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737308504528'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff59789e8>
position   = 7
text       = 'SELECT  from réveillé'

tests/test_smart_completion_public_schema_only.py:390:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='*', start_position=0, display=FormattedText([('', '*')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
_________________ test_file_name_completion[source -expected0] _________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff551fe48>
complete_event = <Mock id='140737309179576'>, text = 'source '
expected = [('~', 0), ('/', 0), ('.', 0), ('..', 0)]

    @patch("litecli.packages.filepaths.list_path", new=dummy_list_path)
    @pytest.mark.parametrize(
        "text,expected",
        [
            ("source ", [("~", 0), ("/", 0), (".", 0), ("..", 0)]),
            ("source /", [("dir1", 0), ("file1.sql", 0), ("file2.sql", 0)]),
            ("source /dir1/", [("subdir1", 0), ("subfile1.sql", 0), ("subfile2.sql", 0)]),
            ("source /dir1/subdir1/", [("lastfile.sql", 0)]),
        ],
    )
    def test_file_name_completion(completer, complete_event, text, expected):
        position = len(text)
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737309179576'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff551fe48>
expected   = [('~', 0), ('/', 0), ('.', 0), ('..', 0)]
position   = 7
text       = 'source '

tests/test_smart_completion_public_schema_only.py:429:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='.', start_position=0, display=FormattedText([('', '.')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='.', start_position=0, display=FormattedText([('', '.')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
________________ test_file_name_completion[source /-expected1] _________________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5540eb8>
complete_event = <Mock id='140737313865344'>, text = 'source /'
expected = [('dir1', 0), ('file1.sql', 0), ('file2.sql', 0)]

    @patch("litecli.packages.filepaths.list_path", new=dummy_list_path)
    @pytest.mark.parametrize(
        "text,expected",
        [
            ("source ", [("~", 0), ("/", 0), (".", 0), ("..", 0)]),
            ("source /", [("dir1", 0), ("file1.sql", 0), ("file2.sql", 0)]),
            ("source /dir1/", [("subdir1", 0), ("subfile1.sql", 0), ("subfile2.sql", 0)]),
            ("source /dir1/subdir1/", [("lastfile.sql", 0)]),
        ],
    )
    def test_file_name_completion(completer, complete_event, text, expected):
        position = len(text)
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737313865344'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff5540eb8>
expected   = [('dir1', 0), ('file1.sql', 0), ('file2.sql', 0)]
position   = 8
text       = 'source /'

tests/test_smart_completion_public_schema_only.py:429:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='dir1', start_position=0, display=FormattedText([('', 'dir1')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='dir1', start_position=0, display=FormattedText([('', 'dir1')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
______________ test_file_name_completion[source /dir1/-expected2] ______________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff551f320>
complete_event = <Mock id='140737313705096'>, text = 'source /dir1/'
expected = [('subdir1', 0), ('subfile1.sql', 0), ('subfile2.sql', 0)]

    @patch("litecli.packages.filepaths.list_path", new=dummy_list_path)
    @pytest.mark.parametrize(
        "text,expected",
        [
            ("source ", [("~", 0), ("/", 0), (".", 0), ("..", 0)]),
            ("source /", [("dir1", 0), ("file1.sql", 0), ("file2.sql", 0)]),
            ("source /dir1/", [("subdir1", 0), ("subfile1.sql", 0), ("subfile2.sql", 0)]),
            ("source /dir1/subdir1/", [("lastfile.sql", 0)]),
        ],
    )
    def test_file_name_completion(completer, complete_event, text, expected):
        position = len(text)
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737313705096'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff551f320>
expected   = [('subdir1', 0), ('subfile1.sql', 0), ('subfile2.sql', 0)]
position   = 13
text       = 'source /dir1/'

tests/test_smart_completion_public_schema_only.py:429:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='subdir1', start_position=0, display=FormattedText([('', 'subdir1')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='subdir1', start_position=0, display=FormattedText([('', 'subdir1')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
__________ test_file_name_completion[source /dir1/subdir1/-expected3] __________

completer = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff547b358>
complete_event = <Mock id='140737308506264'>, text = 'source /dir1/subdir1/'
expected = [('lastfile.sql', 0)]

    @patch("litecli.packages.filepaths.list_path", new=dummy_list_path)
    @pytest.mark.parametrize(
        "text,expected",
        [
            ("source ", [("~", 0), ("/", 0), (".", 0), ("..", 0)]),
            ("source /", [("dir1", 0), ("file1.sql", 0), ("file2.sql", 0)]),
            ("source /dir1/", [("subdir1", 0), ("subfile1.sql", 0), ("subfile2.sql", 0)]),
            ("source /dir1/subdir1/", [("lastfile.sql", 0)]),
        ],
    )
    def test_file_name_completion(completer, complete_event, text, expected):
        position = len(text)
        result = set(
            completer.get_completions(
>               Document(text=text, cursor_position=position), complete_event
            )
        )

complete_event = <Mock id='140737308506264'>
completer  = <litecli.sqlcompleter.SQLCompleter object at 0x7ffff547b358>
expected   = [('lastfile.sql', 0)]
position   = 21
text       = 'source /dir1/subdir1/'

tests/test_smart_completion_public_schema_only.py:429:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Completion(text='lastfile.sql', start_position=0, display=FormattedText([('', 'lastfile.sql')]))

    def __hash__(self):
>       return hash((self.text, self.start_position, self.display, self._display_meta))
E       TypeError: unhashable type: 'FormattedText'

self       = Completion(text='lastfile.sql', start_position=0, display=FormattedText([('', 'lastfile.sql')]))

/nix/store/74ljjjq4ms58xscrh17866y0k6dmnjd1-python3.7-prompt_toolkit-2.0.9/lib/python3.7/site-packages/prompt_toolkit/completion/base.py:74: TypeError
=============================== warnings summary ===============================
tests/test_sqlexecute.py:199
  /build/litecli-1.0.0/tests/test_sqlexecute.py:199: DeprecationWarning: invalid escape sequence \G
    results = run(executor, "\\f test-ae \G")

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 22 failed, 169 passed, 2 skipped, 1 xfailed, 1 xpassed, 1 warnings in 6.17 seconds
builder for '/nix/store/p80kb3qb6i2zaik9pkf32cysn44v54m8-litecli-1.0.0.drv' failed with exit code 1
error: build of '/nix/store/p80kb3qb6i2zaik9pkf32cysn44v54m8-litecli-1.0.0.drv' failed
```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.5, NixOS, 19.03beta171931.3a4ffdd38b5 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03beta171931.3a4ffdd38b5, nixos-unstable-19.09pre170705.1233c8d9e9b, nixos-hardware"`
 - channels(hexa): `"home-manager-18.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58983
