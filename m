From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pylint is broken
Date: Fri, 17 May 2019 21:08:12 +0000
Message-ID: <61646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61646
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Seems like a unit test that checks for the new 3.7 keywords isn't being skipped correctly, which means that pylint-2.2.2 and pylint-2.2.3 is broken for python3.5 and python 3.6

looks like pylint-2.3.1 works for 3.5, 3.6, and 3.7, I'll try to send up a PR

# Steps to reproduce

`nix-shell -p python36Packages.pylint `
or
`nix-shell -p python35Packages.pylint `

## Technical details
```bash
$ nix-shell -p python36Packages.pylint
...
source = '\nasync = "foo"  #@\nawait = "bar"  #@\ndef async():   #@\n    pass\nclass async:   #@\n    pass\n\n'
filename = '<unknown>', mode = 'exec', feature_version = 7

    def parse(source, filename='<unknown>', mode='exec', feature_version=LATEST_MINOR_VERSION):
        """
        Parse the source into an AST node including type comments.
        Similar to compile(source, filename, mode, PyCF_ONLY_AST).

        Set feature_version to limit the syntax parsed to that minor version of
        Python 3.  For example, feature_version=5 will prevent new syntax features
        from Python 3.6+ from being used, such as fstrings.  Currently only
        fully supported for Python 3.5+ with partial support for Python 3.4.
        So, feature_version=3 or less are all equivalent to feature_version=4.

        When feature_version=4, the parser will forbid the use of the async/await
        keywords and the '@' operator, but will not forbid the use of PEP 448
        additional unpacking generalizations, which were also added in Python 3.5.

        When feature_version>=7, 'async' and 'await' are always keywords.
        """
>       return _ast3._parse(source, filename, mode, feature_version)
E         File "<unknown>", line 2
E           async = "foo"  #@
E                 ^
E       SyntaxError: invalid syntax

/nix/store/zilwsac8d1mbnfl2ssvy03dqb45zds5y-python3.6-typed-ast-1.3.4/lib/python3.6/site-packages/typed_ast/ast3.py:62: SyntaxError

The above exception was the direct cause of the following exception:

self = <unittest_checker_base.TestNameChecker object at 0x7fffe94c28d0>

    @unittest.skipIf(sys.version_info >= (3, 7), reason="Needs Python 3.6 or earlier")
    @set_config(const_rgx=re.compile(".+"))
    @set_config(function_rgx=re.compile(".+"))
    @set_config(class_rgx=re.compile(".+"))
    def test_assign_to_new_keyword_py3(self):
        ast = astroid.extract_node(
            """
        async = "foo"  #@
        await = "bar"  #@
        def async():   #@
            pass
        class async:   #@
            pass
>       """
        )

pylint/test/unittest_checker_base.py:248:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/l0ysq8b8ca9i0l0kcvh9cvsfsdlq2apk-python3.6-astroid-2.1.0/lib/python3.6/site-packages/astroid/builder.py:418: in extract_node
    tree = parse(code, module_name=module_name)
/nix/store/l0ysq8b8ca9i0l0kcvh9cvsfsdlq2apk-python3.6-astroid-2.1.0/lib/python3.6/site-packages/astroid/builder.py:275: in parse
    return builder.string_build(code, modname=module_name, path=path)
/nix/store/l0ysq8b8ca9i0l0kcvh9cvsfsdlq2apk-python3.6-astroid-2.1.0/lib/python3.6/site-packages/astroid/builder.py:140: in string_build
    module = self._data_build(data, modname, path)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <astroid.builder.AstroidBuilder object at 0x7fffe882e2b0>
data = '\nasync = "foo"  #@\nawait = "bar"  #@\ndef async():   #@\n    pass\nclass async:   #@\n    pass\n'
modname = '', path = None

    def _data_build(self, data, modname, path):
        """Build tree node from data and add some informations"""
        try:
            node = _parse(data + "\n")
        except (TypeError, ValueError, SyntaxError) as exc:
            raise exceptions.AstroidSyntaxError(
                "Parsing Python code failed:\n{error}",
                source=data,
                modname=modname,
                path=path,
                error=exc,
>           ) from exc
E           astroid.exceptions.AstroidSyntaxError: Parsing Python code failed:
E           invalid syntax (<unknown>, line 2)

/nix/store/l0ysq8b8ca9i0l0kcvh9cvsfsdlq2apk-python3.6-astroid-2.1.0/lib/python3.6/site-packages/astroid/builder.py:174: AstroidSyntaxError
```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.40, NixOS, 19.03.172500.aade6ded796 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172627.c21f08bfedd"`
 - channels(jon): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61646
