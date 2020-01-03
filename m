From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.2.1 -> 2.0.0
Date: Fri, 03 Jan 2020 10:46:52 +0000
Message-ID: <76851.r338028352@nixpkgs.nixlore.dev>
In-Reply-To: <76851@nixpkgs.nixlore.dev>
References: <76851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76851#pullrequestreview-338028352
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

diff LGTM (did not check thoroughly)
`bazel --help` works
`nixpkgs-review` doesn't pass

Missing dependencies:

- `python3.7-annoy-1.16.3`: `h5py`
- `python3.7-gym-0.15.4`, `python3.8-gym-0.15.4`: `opencv-python`

Check failures:
- `python3.7-minio-5.0.5`:
```
    File "/build/minio-5.0.5/minio/helpers.py", line 292, in is_valid_endpoint
      raise InvalidEndpointError('Hostname cannot have a scheme.')
  minio.error.InvalidEndpointError: InvalidEndpointError: message: Hostname cannot have a scheme.

  ----------------------------------------------------------------------
  Ran 133 tests in 0.037s

  FAILED (errors=80)
  Test failed: <unittest.runner.TextTestResult run=133 errors=80 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=133 errors=80 failures=0>
```
