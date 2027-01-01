From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-12-31
Date: Fri, 01 Jan 2027 12:23:12 +0000
Message-ID: <609787.c8280901141@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787#issuecomment-8280901141
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at recent Hydra builds, I think this is required to get `onnxruntime` to build on Linux x84_86 on current `master`.

Namely the `onnx` bump seems to be necessary, to fix the error:

```
onnxruntime> [  FAILED  ] OVEP_Tests/OVEPOVIRModelsExportEPContextTests.ExportEpCtxFromOVIRModel/embed_off, where GetParam() = false
```

Also mentioned in https://github.com/NixOS/nixpkgs/pull/547208#pullrequestreview-5773583051.
