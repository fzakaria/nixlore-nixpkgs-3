From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fakeredis
Date: Thu, 24 Dec 2026 21:43:10 +0000
Message-ID: <607050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607050
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Try to run `darwin-rebuild`, observe build failure.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358336744

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/a8zs66qnssmp842abvqahc81s9mcy6qj-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fakeredis-2.41.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fakeredis-2.41.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed fakeredis-2.41.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-54458-193925659/ in /nix/store/9mkpj2a41cmj6y3sc56q38pj9d29y3vm-python3.14-fakeredis-2.41.0-dist...
patching script interpreter paths in /nix/store/9mkpj2a41cmj6y3sc56q38pj9d29y3vm-python3.14-fakeredis-2.41.0-dist
checking for references to /nix/var/nix/builds/nix-54458-193925659/ in /nix/store/q66rsg7w37qv6i0nn2p9nbf1inpdhif7-python3.14-fakeredis-2.41.0...
patching script interpreter paths in /nix/store/q66rsg7w37qv6i0nn2p9nbf1inpdhif7-python3.14-fakeredis-2.41.0
stripping (with command strip and flags -S) in /nix/store/q66rsg7w37qv6i0nn2p9nbf1inpdhif7-python3.14-fakeredis-2.41.0/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fakeredis
Running phase: pythonMetadataCheckPhase
@nix { "action": "setPhase", "phase": "pythonMetadataCheckPhase" }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
starting redis
waiting for redis to be ready
Could not connect to Valkey at /nix/var/nix/builds/nix-54458-193925659/run/redis.sock: No such file or directory
pytest flags: -m pytest -k not\ \(test_nested_replies_reach_the_client_intact\)\ and\ not\ \(test_acl_cat\[Strict\)\ and\ not\ \(test_exec_bad_arguments\[Strict\) -m not\ \(slow\)
============================= test session starts ==============================
platform darwin -- Python 3.14.11, pytest-9.1.1, pluggy-1.7.0
rootdir: /nix/var/nix/builds/nix-54458-193925659/source
configfile: pyproject.toml
plugins: hypothesis-6.168.1, asyncio-1.5.0, mock-3.17.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collecting ... collecting 482 items / 1 skipped                                               collecting 926 items / 2 skipped                                               collecting 2258 items / 3 skipped                                              collecting 3134 items / 3 skipped                                              collecting 4003 items / 4 skipped                                              collecting 4315 items / 4 skipped                                              collecting 5743 items / 5 skipped                                              collecting 5923 items / 9 skipped                                              collecting 5923 items / 15 skipped                                             collected 6000 items / 230 deselected / 20 skipped / 5770 selected             

test/test_async/test_asyncredis.py ..................................... [  0%]
................................                                         [  1%]
test/test_async/test_blocking.py ........                                [  1%]
test/test_async/test_redis_only.py ssss                                  [  1%]
test/test_async/test_scripts.py ssssssssssss                             [  1%]
test/test_dragonfly/test_bitmap_commands_dragonfly.py ssssssssssssssssss [  1%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [  3%]
ssssssssssssssssssssssssssssssssss                                       [  3%]
test/test_dragonfly/test_cl_throttle.py ssssssssssssssssssssssssssssssss [  4%]
ssssssssssssssss                                                         [  4%]
test/test_dragonfly/test_dragonfly_divergences.py ssssssssssssssssssssss [  4%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [  6%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [  7%]
ssssss                                                                   [  7%]
test/test_internals/test_acl_save_load.py .                              [  7%]
test/test_internals/test_acl_validation.py ...                           [  7%]
test/test_internals/test_async_connection.py ..ss..ss....ss........      [  8%]
test/test_internals/test_expiring_members_set.py ....                    [  8%]
test/test_internals/test_expiry_tracking.py ...........F..               [  8%]
test/test_internals/test_extract_args.py .......                         [  8%]
test/test_internals/test_fake_selector.py ......                         [  8%]
test/test_internals/test_init_args.py ......................s.........   [  9%]
test/test_internals/test_mock.py .                                       [  9%]
test/test_internals/test_model_ttl_fast_path.py ...                      [  9%]
test/test_internals/test_pipeline_internals.py ...                       [  9%]
test/test_internals/test_reply_shaping.py ...........                    [  9%]
test/test_internals/test_tcp_resp_encoding.py ..............             [  9%]
test/test_internals/test_xstream.py ................                     [  9%]
test/test_keyspace_notifications.py ........                             [ 10%]
test/test_kividb/test_command_surface.py sssssssssssssssssssssssssssssss [ 10%]
s..                                                                      [ 10%]
test/test_kividb/test_sortedset_parsing.py sssssssssssssssssssssssssssss [ 11%]
sssssssssssssssssssssss                                                  [ 11%]
test/test_mixins/test_acl_commands.py ..........ssssssss................ [ 12%]
....                                                                     [ 12%]
test/test_mixins/test_bitmap_commands.py ........ssss................... [ 12%]
........................................................................ [ 14%]
.............................ssssssss                                    [ 14%]
test/test_mixins/test_connection_commands.py ............s.s............ [ 15%]
........................................................................ [ 16%]
...........................ss....................s.s.s.s.s.s.s.s.s.s.s.s [ 17%]
.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s [ 18%]
.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s [ 20%]
.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s [ 21%]
.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s [ 22%]
.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s.s [ 23%]
.s.s.s.s.s.s.                                                            [ 24%]
test/test_mixins/test_delex.py ......................................... [ 24%]
...............................                                          [ 25%]
test/test_mixins/test_generic_commands.py .............................. [ 25%]
........................................................................ [ 27%]
..............................................................ssss...... [ 28%]
........................................................................ [ 29%]
........................................................................ [ 30%]
........................................................................ [ 32%]
......                                                                   [ 32%]
test/test_mixins/test_generic_scan_commands.py ......................... [ 32%]
...............s.s.s.s.....................................              [ 33%]
test/test_mixins/test_geo_commands.py .................................. [ 34%]
........................................................................ [ 35%]
........................................................................ [ 36%]
..........................                                               [ 37%]
test/test_mixins/test_hash_commands.py ssss............................. [ 37%]
........................................................................ [ 39%]
...............................ssss........................              [ 40%]
test/test_mixins/test_hash_expire_commands.py ssssssssssssssssssssssssss [ 40%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 41%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 42%]
ss                                                                       [ 43%]
test/test_mixins/test_increx.py ........................................ [ 43%]
F.F..................................................................... [ 44%]
............ssssssss........................                             [ 45%]
test/test_mixins/test_list_commands.py ................................. [ 46%]
........................................................................ [ 47%]
...................................ssss................................. [ 48%]
........................................................................ [ 50%]
...............................s.s.................................sssss [ 51%]
sssssssssssssssssssssss                                                  [ 51%]
test/test_mixins/test_pubsub_commands.py ............................... [ 52%]
..........                                                               [ 52%]
test/test_mixins/test_server_commands.py ....................s.s.s.s.... [ 52%]
.....                                                                    [ 53%]
test/test_mixins/test_set_commands.py ....ssss.......................... [ 53%]
........................................................................ [ 54%]
........................................................................ [ 56%]
..................................ssssssssssssssss                       [ 56%]
test/test_mixins/test_sortedset_commands.py ............................ [ 57%]
......................................................ss....ssss........ [ 58%]
............................................ssss......................ss [ 59%]
..............................ss..................ss.................... [ 61%]
........................................................................ [ 62%]
........................................................................ [ 63%]
........................................................................ [ 64%]
............ssss................                                         [ 65%]
test/test_mixins/test_sortedset_zadd.py ................................ [ 66%]
........................................................................ [ 67%]
................................                                         [ 67%]
test/test_mixins/test_specific_redis_versions/test_redis_6.py ssssssssss [ 68%]
ssssssssssssssssssssssssssssss                                           [ 68%]
test/test_mixins/test_specific_redis_versions/test_redis_8_0_hash_expire.py s [ 68%]
sssssssssssssssssssssssssssssssssssssssssssssssssss                      [ 69%]
test/test_mixins/test_specific_redis_versions/test_redis_8_10_himport.py s [ 69%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 70%]
sssssssssss                                                              [ 70%]
test/test_mixins/test_specific_redis_versions/test_redis_8_2_stream_ref_policy.py s [ 70%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 72%]
sssssssssssssss                                                          [ 72%]
test/test_mixins/test_specific_redis_versions/test_redis_8_4_digest_delex.py s [ 72%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 73%]
sssssss                                                                  [ 73%]
test/test_mixins/test_specific_redis_versions/test_redis_8_4_xreadgroup_claim.py s [ 73%]
sssssssssssssssssssssssssssssssssssssssssss                              [ 74%]
test/test_mixins/test_specific_redis_versions/test_redis_8_6_idmp.py sss [ 74%]
sssssssssssss                                                            [ 74%]
test/test_mixins/test_specific_redis_versions/test_redis_8_8_array_commands.py s [ 74%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 76%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 77%]
sssssssssssssssssssssssssssssssssssssssssssssssssssssssssss              [ 78%]
test/test_mixins/test_specific_redis_versions/test_redis_8_8_stream_cmds.py s [ 78%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 79%]
sssssssssssssssssssssssssss                                              [ 80%]
test/test_mixins/test_specific_redis_versions/test_redis_8_8_zset_count.py s [ 80%]
sssssssssssssssssssssssssss                                              [ 80%]
test/test_mixins/test_stream_groups.py ........ssss....................  [ 81%]
test/test_mixins/test_stream_read_caps.py ssssssssssssssssssssssssssssss [ 81%]
ssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss [ 82%]
ssssssssssssssssssssssssss....                                           [ 83%]
test/test_mixins/test_stream_trimming.py ............................... [ 83%]
.........................................                                [ 84%]
test/test_mixins/test_streams_commands.py ss............................ [ 85%]
........................................................................ [ 86%]
........................................................................ [ 87%]
........................................................................ [ 88%]
........................................................................ [ 90%]
..                                                                       [ 90%]
test/test_mixins/test_string_commands.py ............................... [ 90%]
........................................................................ [ 92%]
........................................................................ [ 93%]
.....ssss............................................................... [ 94%]
.............................................................            [ 95%]
test/test_mixins/test_transactions_commands.py ......................... [ 96%]
........................................................................ [ 97%]
.........                                                                [ 97%]
test/test_mixins/test_xdelex_xackdel.py ................................ [ 97%]
........................................                                 [ 98%]
test/test_subkey_notifications.py ssssssssssssssssssssssssssssssssssssss [ 99%]
ssssssssss                                                               [ 99%]
test/test_tcp_server/test_connectivity.py ............s                  [ 99%]
test/test_tcp_server/test_pubsub.py .                                    [ 99%]
test/test_valkey/test_raise_exception.py ....                            [ 99%]
test/test_valkey/test_valkey_init_args.py ...........                    [100%]

=================================== FAILURES ===================================
__________________ test_hash_fields_expire_in_order_and_once ___________________

    def test_hash_fields_expire_in_order_and_once():
        h = Hash()
        now = current_time()
        for field in (b"a", b"b", b"c", b"d"):
            h[field] = b"v"
        h.set_key_expireat(b"c", now + 20)
        h.set_key_expireat(b"a", now + 40)
        h.set_key_expireat(b"d", now + 10_000)
        time.sleep(0.03)
>       assert h.keys() == [b"a", b"b", b"d"]
E       AssertionError: assert [b'b', b'd'] == [b'a', b'b', b'd']
E         
E         At index 0 diff: b'b' != b'a'
E         Right contains one more item: b'd'
E         
E         Full diff:
E           [
E         -     b'a',
E               b'b',
E               b'd',
E           ]

test/test_internals/test_expiry_tracking.py:121: AssertionError
_____________________ test_increx_byfloat_bounds[Strict2] ______________________

r = <valkey.client.Valkey(<valkey.connection.ConnectionPool(<valkey.connection.Connection(host=localhost,port=6390,db=2)>)>)>

    def test_increx_byfloat_bounds(r: ClientType):
        r.set("key", 5)
        assert _as_floats(testtools.raw_command(r, "INCREX", "key", "BYFLOAT", 2.5, "UBOUND", 7.4)) == [5.0, 0.0]
>       assert _as_floats(testtools.raw_command(r, "INCREX", "key", "BYFLOAT", 2.5, "UBOUND", 7.4, "SATURATE")) == [
            7.4,
            2.4,
        ]
E       assert [7.4, 2.4000000000000004] == [7.4, 2.4]
E         
E         At index 1 diff: 2.4000000000000004 != 2.4
E         
E         Full diff:
E           [
E               7.4,
E         -     2.4,
E         +     2.4000000000000004,
E           ]

test/test_mixins/test_increx.py:90: AssertionError
_____________________ test_increx_byfloat_bounds[Strict3] ______________________

r = <valkey.client.Valkey(<valkey.connection.ConnectionPool(<valkey.connection.Connection(host=localhost,port=6390,db=2)>)>)>

    def test_increx_byfloat_bounds(r: ClientType):
        r.set("key", 5)
        assert _as_floats(testtools.raw_command(r, "INCREX", "key", "BYFLOAT", 2.5, "UBOUND", 7.4)) == [5.0, 0.0]
>       assert _as_floats(testtools.raw_command(r, "INCREX", "key", "BYFLOAT", 2.5, "UBOUND", 7.4, "SATURATE")) == [
            7.4,
            2.4,
        ]
E       assert [7.4, 2.4000000000000004] == [7.4, 2.4]
E         
E         At index 1 diff: 2.4000000000000004 != 2.4
E         
E         Full diff:
E           [
E               7.4,
E         -     2.4,
E         +     2.4000000000000004,
E           ]

test/test_mixins/test_increx.py:90: AssertionError
=============================== warnings summary ===============================
../../../../../store/8dcw3akq72rzdnpwrp2xx1gyvcrf7jbc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
  /nix/store/8dcw3akq72rzdnpwrp2xx1gyvcrf7jbc-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: generate_report_on_test
  
    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

test/test_internals/test_fake_selector.py:58
  /nix/var/nix/builds/nix-54458-193925659/source/test/test_internals/test_fake_selector.py:58: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(10)

test/test_mixins/test_connection_commands.py::TestFakeStrictRedisConnectionErrors::test_hmset[FakeStrict2]
test/test_mixins/test_connection_commands.py::TestFakeStrictRedisConnectionErrors::test_hmset[FakeStrict3]
  /nix/var/nix/builds/nix-54458-193925659/source/test/test_mixins/test_connection_commands.py:723: DeprecationWarning: FakeValkey.hmset() is deprecated. Use FakeValkey.hset() instead.
    r.hmset("name", {"key": 1})

test/test_mixins/test_hash_commands.py::test_hmset_empty_raises_error[Strict2]
test/test_mixins/test_hash_commands.py::test_hmset_empty_raises_error[Strict3]
  /nix/var/nix/builds/nix-54458-193925659/source/test/test_mixins/test_hash_commands.py:260: DeprecationWarning: Valkey.hmset() is deprecated. Use Valkey.hset() instead.
    r.hmset("foo", {})

test/test_mixins/test_hash_commands.py::test_hmset_empty_raises_error[FakeStrict2]
test/test_mixins/test_hash_commands.py::test_hmset_empty_raises_error[FakeStrict3]
  /nix/var/nix/builds/nix-54458-193925659/source/test/test_mixins/test_hash_commands.py:260: DeprecationWarning: FakeValkey.hmset() is deprecated. Use FakeValkey.hset() instead.
    r.hmset("foo", {})

test/test_mixins/test_hash_commands.py::test_hmset_wrong_type[Strict2]
test/test_mixins/test_hash_commands.py::test_hmset_wrong_type[Strict3]
  /nix/var/nix/builds/nix-54458-193925659/source/test/test_mixins/test_hash_commands.py:274: DeprecationWarning: Valkey.hmset() is deprecated. Use Valkey.hset() instead.
    r.hmset("foo", {"key": "value"})

test/test_mixins/test_hash_commands.py::test_hmset_wrong_type[FakeStrict2]
test/test_mixins/test_hash_commands.py::test_hmset_wrong_type[FakeStrict3]
  /nix/var/nix/builds/nix-54458-193925659/source/test/test_mixins/test_hash_commands.py:274: DeprecationWarning: FakeValkey.hmset() is deprecated. Use FakeValkey.hset() instead.
    r.hmset("foo", {"key": "value"})

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_internals/test_expiry_tracking.py::test_hash_fields_expire_in_order_and_once - AssertionError: assert [b'b', b'd'] == [b'a', b'b', b'd']
  
  At index 0 diff: b'b' != b'a'
  Right contains one more item: b'd'
  
  Full diff:
    [
  -     b'a',
        b'b',
        b'd',
    ]
FAILED test/test_mixins/test_increx.py::test_increx_byfloat_bounds[Strict2] - assert [7.4, 2.4000000000000004] == [7.4, 2.4]
  
  At index 1 diff: 2.4000000000000004 != 2.4
  
  Full diff:
    [
        7.4,
  -     2.4,
  +     2.4000000000000004,
    ]
FAILED test/test_mixins/test_increx.py::test_increx_byfloat_bounds[Strict3] - assert [7.4, 2.4000000000000004] == [7.4, 2.4]
  
  At index 1 diff: 2.4000000000000004 != 2.4
  
  Full diff:
    [
        7.4,
  -     2.4,
  +     2.4000000000000004,
    ]
= 3 failed, 3897 passed, 1890 skipped, 230 deselected, 12 warnings in 101.82s (0:01:41) =
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/f7g68a6k3h2hg5rc93rxh04nrq6v38gv-source`

### Notify maintainers

@fabaff

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607050
