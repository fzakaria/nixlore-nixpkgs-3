From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus: Split options listenAddress and port
Date: Sat, 22 Aug 2020 11:25:55 +0000
Message-ID: <87700.c678628902@nixpkgs.nixlore.dev>
In-Reply-To: <87700@nixpkgs.nixlore.dev>
References: <87700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87700#issuecomment-678628902
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the prometheus test fails for me, but could be unrelated:
```
...
store: must succeed: thanos bucket ls --objstore.config-file=/nix/store/mcprpfh8v6nwdszdivsjdg7svcyrsb2j-objstore.yaml --output=json | jq .thanos.labels.some_label | grep 'required by thanos'
store # [   54.409730] thanos[723]: level=info ts=2020-08-22T11:17:39.875663834Z caller=fetcher.go:452 component=block.BaseFetcher msg="successfully synchronized block metadata" duration=36.664437ms cached=5 returned=5 partial=0
store # Error parsing commandline arguments: expected command but got "bucket"
store # thanos: error: expected command but got "bucket"
store: output:
error:
Traceback (most recent call last):
  File "/nix/store/4b045jb1sipmsng54lz7xcf41bw3ni10-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 894, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 64, in <module>
  File "/nix/store/4b045jb1sipmsng54lz7xcf41bw3ni10-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 421, in succeed
    raise Exception(
Exception: command `thanos bucket ls --objstore.config-file=/nix/store/mcprpfh8v6nwdszdivsjdg7svcyrsb2j-objstore.yaml --output=json | jq .thanos.labels.some_label | grep 'required by thanos'` failed (exit code 1)
cleaning up
```
