From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 0.92.2 -> 0.93.2
Date: Tue, 21 May 2019 08:26:20 +0000
Message-ID: <61754.c494292600@nixpkgs.nixlore.dev>
In-Reply-To: <61754@nixpkgs.nixlore.dev>
References: <61754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61754#issuecomment-494292600
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~It seems the asynctest bump leads to one `mitmproxy` check failing:~

Result of `nix-review pr 61754`

  1 package failed to build:
- mitmproxy

  7 package were build:
- home-assistant
  - home-assistant-cli
  - python37Packages.aioresponses
  - python37Packages.asynctest
  - python37Packages.pyatv
  - python37Packages.pyhomematic
  - python37Packages.zeep

---
The failing test trace:
```log
__________ TestTermLog.test_output[None-expected_out0-expected_err0] ___________

self = <test.mitmproxy.addons.test_termlog.TestTermLog object at 0x7fffeb8d4940>
outfile = None, expected_out = ['one', 'three'], expected_err = ['four']
capfd = <_pytest.capture.CaptureFixture object at 0x7fffeb8cc5c0>

    @pytest.mark.usefixtures('capfd')
    @pytest.mark.parametrize('outfile, expected_out, expected_err', [
        (None, ['one', 'three'], ['four']),
        (sys.stdout, ['one', 'three', 'four'], []),
        (sys.stderr, [], ['one', 'three', 'four']),
    ])
    def test_output(self, outfile, expected_out, expected_err, capfd):
    # ...
```
