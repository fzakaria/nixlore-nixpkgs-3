From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyarrow: fix running tests on hydra
Date: Fri, 26 Oct 2018 03:03:08 +0000
Message-ID: <49130.c433271158@nixpkgs.nixlore.dev>
In-Reply-To: <49130@nixpkgs.nixlore.dev>
References: <49130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49130#issuecomment-433271158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49130&attempt_id=17b59607-47be-4578-ba13-2eb382c091d7)

Attempted: python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
pyarrow/tests/test_ipc.py::test_pandas_serialize_round_trip_multi_index PASSED [ 61%]
pyarrow/tests/test_ipc.py::test_serialize_pandas_empty_dataframe PASSED  [ 61%]
pyarrow/tests/test_ipc.py::test_pandas_serialize_round_trip_not_string_columns PASSED [ 61%]
pyarrow/tests/test_ipc.py::test_serialize_pandas_no_preserve_index PASSED [ 61%]
pyarrow/tests/test_ipc.py::test_serialize_with_pandas_objects PASSED     [ 61%]
pyarrow/tests/test_ipc.py::test_schema_batch_serialize_methods PASSED    [ 61%]
pyarrow/tests/test_ipc.py::test_schema_serialization_with_metadata PASSED [ 62%]
pyarrow/tests/test_jvm.py::test_jvm_buffer
builder for '/nix/store/v0qh415rbcmjpqkgkz4appk0z18jg861-python3.6-pyarrow-0.11.0.drv' failed with exit code 97
error: build of '/nix/store/dfhgzrk4iksj9w9574f3b1icw8dmz8dz-python2.7-pyarrow-0.11.0.drv', '/nix/store/v0qh415rbcmjpqkgkz4appk0z18jg861-python3.6-pyarrow-0.11.0.drv' failed
```
