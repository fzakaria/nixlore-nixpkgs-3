From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pylint tests are being run (and fail) as part of the package installation
Date: Sun, 02 Dec 2018 15:51:12 +0000
Message-ID: <51394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51394
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ran `nixos-rebuild boot --upgrade`. For some reason there are pylint tests running for ~8 minutes that eventually end up in a failure.

PyLint test failures
```
=================================== FAILURES ===================================
____________________ test_functional[missing_final_newline] ____________________

test_file = <test_functional.FunctionalTestFile object at 0x7fffee391208>

    @pytest.mark.parametrize("test_file", TESTS, ids=TESTS_NAMES)
    def test_functional(test_file):
        LintTest = LintModuleOutputUpdate(test_file) if UPDATE else LintModuleTest(test_file)
        LintTest.setUp()
>       LintTest._runTest()

pylint/test/test_functional.py:378:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <test_functional.LintModuleTest object at 0x7fffe6884eb8>

    def _runTest(self):
        self._linter.check([self._test_file.module])

        expected_messages, expected_text = self._get_expected()
        received_messages, received_text = self._get_received()

        if expected_messages != received_messages:
            msg = ['Wrong results for file "%s":' % (self._test_file.base)]
            missing, unexpected = multiset_difference(expected_messages,
                                                      received_messages)
            if missing:
                msg.append('\nExpected in testdata:')
                msg.extend(' %3d: %s' % msg for msg in sorted(missing))
            if unexpected:
                msg.append('\nUnexpected in testdata:')
                msg.extend(' %3d: %s' % msg for msg in sorted(unexpected))
>           pytest.fail('\n'.join(msg))
E           Failed: Wrong results for file "missing_final_newline":
E
E           Unexpected in testdata:
E              4: mixed-line-endings

pylint/test/test_functional.py:322: Failed
__________________________ test_libmodule[distutils] ___________________________

test_module_location = '/nix/store/6lm4gi5iv8fbf1b1mm6g3gfnnv63f1gn-python3-3.7.1/lib/python3.7'
test_module_name = 'distutils'

    @pytest.mark.acceptance
    @pytest.mark.parametrize(("test_module_location", "test_module_name"),
                             MODULES_TO_CHECK, ids=MODULES_NAMES)
    def test_libmodule(test_module_location, test_module_name):
        os.chdir(test_module_location)
        with _patch_stdout(io.StringIO()):
            try:
>               pylint.lint.Run([test_module_name, '--enable=all', '--ignore=test'])

/build/pylint-2.1.1/pylint/test/acceptance/test_stdlib.py:46:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/lint.py:1394: in __init__
    linter.check(args)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/lint.py:801: in check
    self._do_check(files_or_modules)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/lint.py:938: in _do_check
    self.check_astroid_module(ast_node, walker, rawcheckers, tokencheckers)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/lint.py:1018: in check_astroid_module
    walker.walk(ast_node)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/utils.py:1162: in walk
    self.walk(child)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/utils.py:1162: in walk
    self.walk(child)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/utils.py:1162: in walk
    self.walk(child)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/utils.py:1162: in walk
    self.walk(child)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/utils.py:1162: in walk
    self.walk(child)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/utils.py:1159: in walk
    cb(astroid)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/checkers/base.py:1509: in visit_assignname
    self._check_name('variable', node.name, node)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/checkers/base.py:1568: in _check_name
    if match is None and not _should_exempt_from_invalid_name(node):
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/checkers/base.py:1544: in _should_exempt_from_invalid_name
    inferred = utils.safe_infer(node)
../../../drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/checkers/utils.py:828: in safe_infer
    value = next(inferit)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/protocols.py:261: in for_assigned_stmts
    for lst in self.iter.infer(context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:211: in infer_call
    for callee in self.func.infer(context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:293: in infer_attribute
    for owner in self.expr.infer(context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/protocols.py:514: in with_assigned_stmts
    for result in _infer_context_manager(self, mgr, context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/protocols.py:470: in _infer_context_manager
    yield from yield_point.value.infer(context=context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:429: in _infer_boolop
    for pair in itertools.product(*values):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:112: in yes_if_nothing_inferred
    for node in func(*args, **kwargs):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:466: in _filter_operation_errors
    for result in infer_callable(self, context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:727: in _infer_binop
    for lhs in left.infer(context=lhs_context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:112: in yes_if_nothing_inferred
    for node in func(*args, **kwargs):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:466: in _filter_operation_errors
    for result in infer_callable(self, context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:733: in _infer_binop
    for rhs in right.infer(context=rhs_context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:211: in infer_call
    for callee in self.func.infer(context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:293: in infer_attribute
    for owner in self.expr.infer(context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:429: in _infer_boolop
    for pair in itertools.product(*values):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:112: in yes_if_nothing_inferred
    for node in func(*args, **kwargs):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:466: in _filter_operation_errors
    for result in infer_callable(self, context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:727: in _infer_binop
    for lhs in left.infer(context=lhs_context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:112: in yes_if_nothing_inferred
    for node in func(*args, **kwargs):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:466: in _filter_operation_errors
    for result in infer_callable(self, context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:733: in _infer_binop
    for rhs in right.infer(context=rhs_context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:211: in infer_call
    for callee in self.func.infer(context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:293: in infer_attribute
    for owner in self.expr.infer(context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:89: in wrapped
    generator = _func(node, context, **kwargs)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:812: in infer_assign
    stmts = list(self.assigned_stmts(context=context))
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:219: in infer_call
    context=callcontext,
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/scoped_nodes.py:1628: in infer_call_result
    yield from returnnode.value.infer(context)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:211: in infer_call
    for callee in self.func.infer(context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/inference.py:293: in infer_attribute
    for owner in self.expr.infer(context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/util.py:148: in limit_inference
    yield from islice(iterator, size)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/context.py:107: in cache_generator
    for result in generator:
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:125: in raise_if_nothing_inferred
    yield next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/decorators.py:92: in wrapped
    res = next(generator)
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/bases.py:125: in _infer_stmts
    for inferred in stmt.infer(context=context):
../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/node_classes.py:325: in infer
    return self._explicit_inference(self, context, **kwargs)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

func = <function register_builtin_transform.<locals>._transform_wrapper at 0x7ffff06e9ea0>
instance = None
args = (<Call l.1044 at 0x7fffed980208>, <astroid.context.InferenceContext object at 0x7fffd9ad0570>)
kwargs = {}
_cache = {(<function register_builtin_transform.<locals>._transform_wrapper at 0x7ffff06e9510>, <Call l.41 at 0x7fffec96ca58>):...als>._transform_wrapper at 0x7ffff06e9510>, <Call l.10 at 0x7fffec8e2da0>): [<Super.Meta l.10 at 0x7fffec94dd68>], ...}

    @wrapt.decorator
    def _inference_tip_cached(func, instance, args, kwargs, _cache={}):
        """Cache decorator used for inference tips"""
        node = args[0]
        try:
>           return iter(_cache[func, node])
E           RecursionError: maximum recursion depth exceeded in comparison

../../../rhxrmqqfn0fm1568cc9iy7k0h8fjg8av-python3.7-astroid-2.0.4/lib/python3.7/site-packages/astroid/__init__.py:89: RecursionError
=============================== warnings summary ===============================
pylint/test/test_func.py::test_functionality[func_w0801.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0623_py30.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0613.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0612.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0611.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0406.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0405.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0404.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0401_package]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0401_disabled_in_func.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0401_disabled.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0401.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_w0233.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_variables_unused_name_from_wilcard_import.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_unused_import_py30.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_typecheck_callfunc_assigment.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_nonregr___file___global.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_no_dummy_redefined.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_nameerror_on_string_substitution.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_module___dict__.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_loopvar_in_dict_comp_py27.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_logging_not_lazy_with_logger.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_i0022.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_i0020.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_i0014.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_i0013.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_i0012.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_i0011.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_first_arg.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_excess_escapes.py]
  <unknown>:7: DeprecationWarning: invalid escape sequence \[
  <unknown>:8: DeprecationWarning: invalid escape sequence \/
  <unknown>:9: DeprecationWarning: invalid escape sequence \`
  <unknown>:15: DeprecationWarning: invalid escape sequence \o
  <unknown>:17: DeprecationWarning: invalid escape sequence \8
  <unknown>:30: DeprecationWarning: invalid escape sequence \P
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_e13xx.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_e12xx.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_e0204.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_e0012.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_dotted_ancestor.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_disable_linebased.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_bug113231.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_block_disable_msg.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_func.py::test_functionality[func_bad_cont_dictcomp_py27.py]
  /build/pylint-2.1.1/pylint/test/test_func.py:91: DeprecationWarning: 'U' mode is deprecated
    with open(self.output, 'U') as fobj:

pylint/test/test_functional.py::test_functional[with_using_generator]
  /nix/store/drjf1x69y3lwna4niphh8ydbd18hpl0q-python3.7-pylint-2.1.1/lib/python3.7/site-packages/pylint/checkers/typecheck.py:80: DeprecationWarning: Using or importing the ABCs from 'collections' instead of from 'collections.abc' is deprecated, and in 3.8 it will stop working
    if (isinstance(elem, collections.Sequence) and

pylint/test/test_functional.py::test_functional[future_unicode_literals]
  <unknown>:5: DeprecationWarning: invalid escape sequence \u

pylint/test/test_functional.py::test_functional[anomalous_unicode_escape_py3]
  <unknown>:5: DeprecationWarning: invalid escape sequence \u
  <unknown>:6: DeprecationWarning: invalid escape sequence \U
  <unknown>:8: DeprecationWarning: invalid escape sequence \N

pylint/test/test_self.py::TestRunTC::()::test_generate_config_disable_symbolic_names
  /build/pylint-2.1.1/pylint/test/test_self.py:187: DeprecationWarning: This method will be removed in future versions.  Use 'parser.read_file()' instead.
    parser.readfp(out)

-- Docs: https://docs.pytest.org/en/latest/warnings.html
 2 failed, 839 passed, 38 skipped, 1 deselected, 51 warnings in 547.32 seconds =
builder for '/nix/store/xzanri56mqgg0ziab7s0hspwlgw0q8l0-python3.7-pylint-2.1.1.drv' failed with exit code 1
cannot build derivation '/nix/store/il79m0k48dm51fbwgzl1v6dqkjmfzydi-python3.7-soco-0.16.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7igrlbzga8jyr1j75d9pfvggx39y5yyz-beets-1.4.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xrrq081lfvv8cr9508bz9lgws77y9gip-beet.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ss4kwqn8h8lj40fzg5rfdlcvz21m6cap-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mkr24i26hd92vzmw1c1k70597zxj9abj-nixos-system-shirobox-19.03pre161416.7041972128a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mkr24i26hd92vzmw1c1k70597zxj9abj-nixos-system-shirobox-19.03pre161416.7041972128a.drv' failed
```
### Steps to reproduce

1. Depend on pylint (indirectly?);
2. `nixos-rebuild boot --upgrade`
3. observe `/nix/store/*/bin/python3.7m /nix/store/*-python3.7-pytest-3.9.3/bin/.pytest-wrapped pylint/test -k not test_good_comprehension_checks` running for ~10 minutes as part of package installation process.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.10, NixOS, 19.03pre153894.a1935724197 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(root): `"nixos-19.03pre161416.7041972128a"`
 - channels(nagisa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51394
