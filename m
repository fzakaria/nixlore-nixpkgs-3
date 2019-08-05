From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] pgcli: 2.0.2 -> 2.1.1
Date: Mon, 05 Aug 2019 08:47:41 +0000
Message-ID: <66039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66039
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Currently, the tests are breaking, and I'm not quite sure why yet.
```
=================================== FAILURES ===================================
____________________________ test_multihost_db_uri _____________________________

tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_multihost_db_uri0')

    def test_multihost_db_uri(tmpdir):
        with mock.patch.object(PGCli, "connect") as mock_connect:
            cli = PGCli(pgclirc_file=str(tmpdir.join("rcfile")))
            cli.connect_uri(
                "postgres://bar:foo@baz1.com:2543,baz2.com:2543,baz3.com:2543/testdb"
            )
        mock_connect.assert_called_with(
            database="testdb",
            host="baz1.com,baz2.com,baz3.com",
            user="bar",
            passwd="foo",
>           port="2543,2543,2543",
        )

tests/test_main.py:326:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/zi1b5igc0ajfhj0z4mbvysc9aizf8ky1-python3.7-mock-2.0.0/lib/python3.7/site-packages/mock/mock.py:937: in assert_called_with
    six.raise_from(AssertionError(_error_message(cause)), cause)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

value = None, from_value = None

>   ???
E   AssertionError: Expected call: connect(database='testdb', host='baz1.com,baz2.com,baz3.com', passwd='foo', port='2543,2543,2543', user='bar')
E   Actual call: connect(database='testdb', host='baz1.com', passwd='foo', port='2543,baz2.com:2543,baz3.com:2543', user='bar')

<string>:3: AssertionError
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66039
base-commit: c72fff2e030d843cd6d50a34ced4ec3c85d2cef3
