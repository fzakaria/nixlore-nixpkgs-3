From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mycli: 1.6.0 -> 1.17.0
Date: Tue, 07 Aug 2018 07:11:46 +0000
Message-ID: <44571.rc208120861@nixpkgs.nixlore.dev>
In-Reply-To: <44571.rc208120434@nixpkgs.nixlore.dev>
References: <44571@nixpkgs.nixlore.dev> <44571.rc208120434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44571#discussion_r208120861
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
> @@ -1,28 +1,29 @@
>  { lib
> -, python
> +, python2

I added a comment about it above, pasting here as well.

I tried using python3, the tests fail like this:
```sh-session
=================================== FAILURES ===================================
________________________________ test_list_dsn _________________________________

    def test_list_dsn():
        runner = CliRunner()
        with NamedTemporaryFile(mode="w") as myclirc:
            myclirc.write(dedent("""\
                [alias_dsn]
                test = mysql://test/test
                [main]
                log_file = /tmp/mycli.test.log
                """))
            myclirc.flush()
            args = ['--list-dsn', '--myclirc', myclirc.name]
            result = runner.invoke(cli, args=args)
>           assert result.output == "test\n"
E           AssertionError: assert '' == 'test\n'
E             + test

args       = ['--list-dsn', '--myclirc', '/build/tmpbldvl9dg']
myclirc    = <tempfile._TemporaryFileWrapper object at 0x7fffedb39da0>
result     = <Result RuntimeError('Click will abort further execution because Python 3 was configured to use ASCII as encoding for ... suitable UTF-8\nlocales were discovered.  This most likely requires resolving\nby reconfiguring the locale system.',)>
runner     = <click.testing.CliRunner object at 0x7fffedb39dd8>

test/test_main.py:287: AssertionError
==== 1 failed, 186 passed, 59 skipped, 1 xfailed, 1 xpassed in 5.42 seconds ====
builder for '/nix/store/m4vvpfnpgnlsa265cagv1hq99yfh5fs8-mycli-1.17.0.drv' failed with exit code 1
e
```
I put `python2` there for now, we can revisit in a separate PR.
